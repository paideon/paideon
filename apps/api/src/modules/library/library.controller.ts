import {
  BadRequestException,
  Body,
  Controller,
  Get,
  Param,
  Patch,
  Post,
  Query,
  UploadedFile,
  UseGuards,
  UseInterceptors,
} from '@nestjs/common';
import { FileInterceptor } from '@nestjs/platform-express';
import { CurrentUser } from '../auth/decorators/current-user.decorator';
import { CapabilityGuard } from '../access/capability.guard';
import { RequireCapability } from '../access/require-capability.decorator';
import { JwtAuthGuard } from '../auth/guards/jwt-auth.guard';
import type { JwtPayload } from '../auth/types/jwt-payload.type';
import {
  AddCopyDto,
  BooksQueryDto,
  CheckoutDto,
  CreateBookDto,
  RenewDto,
  ReturnDto,
  UpdateBookDto,
  WaiveFineDto,
} from './dto/library.dto';
import { LibraryService } from './library.service';
import { ZodBody } from '../../common/pipes/zod-validation.pipe';
import {
  LibrarySettingsPatchSchema,
  type LibrarySettingsPatchData,
} from '@paideon/contracts';

type CsvUpload = { buffer: Buffer; originalname: string };

@Controller('library')
@UseGuards(JwtAuthGuard, CapabilityGuard)
export class LibraryController {
  constructor(private readonly library: LibraryService) {}

  // Everyone holds the Reader role, which includes searching the catalogue.
  @RequireCapability('library.catalog.search')
  @Get('books')
  listBooks(@CurrentUser() user: JwtPayload, @Query() query: BooksQueryDto) {
    return this.library.listBooks(user.schoolId, query);
  }

  @RequireCapability('library.catalog.edit')
  @Post('books')
  createBook(@CurrentUser() user: JwtPayload, @Body() dto: CreateBookDto) {
    return this.library.createBook(user.schoolId, dto);
  }

  @RequireCapability('library.catalog.edit')
  @Patch('books/:id')
  updateBook(
    @CurrentUser() user: JwtPayload,
    @Param('id') id: string,
    @Body() dto: UpdateBookDto,
  ) {
    return this.library.updateBook(user.schoolId, id, dto);
  }

  @RequireCapability('library.catalog.edit')
  @Post('books/:id/copies')
  addCopy(
    @CurrentUser() user: JwtPayload,
    @Param('id') id: string,
    @Body() dto: AddCopyDto,
  ) {
    return this.library.addCopy(user.schoolId, id, dto.barcode);
  }

  @RequireCapability('library.catalog.edit')
  @Post('books/import')
  @UseInterceptors(
    FileInterceptor('file', { limits: { fileSize: 10 * 1024 * 1024 } }),
  )
  importBooks(
    @CurrentUser() user: JwtPayload,
    @UploadedFile() file?: CsvUpload,
  ) {
    if (!file?.buffer || !file.originalname.toLowerCase().endsWith('.csv')) {
      throw new BadRequestException('Upload a CSV file in the file field.');
    }
    return this.library.importCsv(user.schoolId, file.buffer.toString('utf8'));
  }

  @RequireCapability('library.history.view')
  @Get('members')
  members(@CurrentUser() user: JwtPayload, @Query('search') search?: string) {
    return this.library.searchMembers(user.schoolId, search);
  }

  @RequireCapability('library.history.view')
  @Get('members/:id')
  memberDetail(@CurrentUser() user: JwtPayload, @Param('id') id: string) {
    return this.library.memberDetail(user.schoolId, id);
  }

  @RequireCapability('library.lend')
  @Post('circulation/checkout')
  checkout(@CurrentUser() user: JwtPayload, @Body() dto: CheckoutDto) {
    return this.library.checkout(
      user.schoolId,
      user.sub,
      dto.memberBarcode,
      dto.copyBarcode,
    );
  }

  @RequireCapability('library.lend')
  @Post('circulation/return')
  returnCopy(@CurrentUser() user: JwtPayload, @Body() dto: ReturnDto) {
    return this.library.returnCopy(user.schoolId, user.sub, dto.copyBarcode);
  }

  @RequireCapability('library.lend')
  @Post('circulation/renew')
  renew(@CurrentUser() user: JwtPayload, @Body() dto: RenewDto) {
    return this.library.renew(user.schoolId, dto.copyBarcode);
  }

  @RequireCapability('library.fine.manage')
  @Get('fines')
  unpaidFines(
    @CurrentUser() user: JwtPayload,
    @Query('memberId') memberId?: string,
  ) {
    return this.library.unpaidFines(user.schoolId, memberId);
  }

  @RequireCapability('library.fine.manage')
  @Patch('fines/:id/pay')
  payFine(@CurrentUser() user: JwtPayload, @Param('id') id: string) {
    return this.library.payFine(user.schoolId, id);
  }

  @RequireCapability('library.fine.manage')
  @Patch('fines/:id/waive')
  waiveFine(
    @CurrentUser() user: JwtPayload,
    @Param('id') id: string,
    @Body() dto: WaiveFineDto,
  ) {
    return this.library.waiveFine(user.schoolId, user.sub, id, dto.reason);
  }

  @RequireCapability('library.report.view')
  @Get('reports/overdue')
  overdue(@CurrentUser() user: JwtPayload) {
    return this.library.overdue(user.schoolId);
  }

  @RequireCapability('library.report.view')
  @Get('reports/stats')
  stats(@CurrentUser() user: JwtPayload) {
    return this.library.stats(user.schoolId);
  }

  @RequireCapability(
    'library.settings.manage',
    'library.lend',
    'library.report.view',
  )
  @Get('settings')
  settings(@CurrentUser() user: JwtPayload) {
    return this.library.settings(user.schoolId);
  }

  @RequireCapability('library.settings.manage')
  @Patch('settings')
  updateSettings(
    @CurrentUser() user: JwtPayload,
    @ZodBody(LibrarySettingsPatchSchema) dto: LibrarySettingsPatchData,
  ) {
    return this.library.updateSettings(user.schoolId, dto);
  }
}

// A person's own library record: loans and fines. It only ever reads the
// rows of the person in the access token; the Reader role (held by everyone)
// is what lets them ask.
@Controller('library/me')
@UseGuards(JwtAuthGuard, CapabilityGuard)
@RequireCapability('library.own.use')
export class MyLibraryController {
  constructor(private readonly library: LibraryService) {}

  // ?scope=current (default) lists books still out; ?scope=history lists
  // books already returned (or lost).
  @Get('loans')
  myLoans(@CurrentUser() user: JwtPayload, @Query('scope') scope?: string) {
    if (scope !== undefined && scope !== 'current' && scope !== 'history') {
      throw new BadRequestException('scope must be "current" or "history".');
    }
    return this.library.myLoans(user.schoolId, user.sub, scope ?? 'current');
  }

  @Get('fines')
  myFines(@CurrentUser() user: JwtPayload) {
    return this.library.myFines(user.schoolId, user.sub);
  }
}
