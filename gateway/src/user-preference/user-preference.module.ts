import { Module } from '@nestjs/common';
import { UserPreferenceService } from './user-preference.service';
import { UserPreferenceController } from './user-preference.controller';
import { ClientsModule, Transport } from '@nestjs/microservices';
import {
  USER_PREFERENCE_PACKAGE_NAME,
  USER_PREFERENCE_SERVICE_NAME,
} from './user-preference.pb';
import { ConfigModule, ConfigService } from '@nestjs/config';

@Module({
  imports: [
    ClientsModule.registerAsync([
      {
        imports: [ConfigModule],
        name: USER_PREFERENCE_SERVICE_NAME,
        useFactory: async (configService: ConfigService) => ({
          transport: Transport.GRPC,
          options: {
            url: configService.getOrThrow('USER_PREFERENCE_URL'),
            package: USER_PREFERENCE_PACKAGE_NAME,
            protoPath:
              'node_modules/yurineko-microservice-proto/proto/user-preference.proto',
          },
        }),
        inject: [ConfigService],
      },
    ]),
  ],
  controllers: [UserPreferenceController],
  providers: [UserPreferenceService],
})
export class UserPreferenceModule {}
