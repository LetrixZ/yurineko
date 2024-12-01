import {
  ArgumentsHost,
  Catch,
  ExceptionFilter,
  HttpException,
  HttpStatus,
} from '@nestjs/common';
import { HttpArgumentsHost } from '@nestjs/common/interfaces';
import { Request, Response } from 'express';

@Catch(HttpException)
export class HttpExceptionFilter implements ExceptionFilter {
  catch(exception: HttpException, host: ArgumentsHost) {
    const ctx: HttpArgumentsHost = host.switchToHttp();
    const res: Response = ctx.getResponse<Response>();
    const req: Request = ctx.getRequest<Request>();
    const status: HttpStatus = exception.getStatus();

    if ([HttpStatus.BAD_REQUEST, HttpStatus.NOT_FOUND].includes(status)) {
      const res: any = exception.getResponse();

      return { status, error: [res.message] };
    }

    return {
      status: HttpStatus.INTERNAL_SERVER_ERROR,
      error: ['Internal server error'],
    };
  }
}
