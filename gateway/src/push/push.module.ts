import { Module } from '@nestjs/common';
import { PushService } from './push.service';
import { PushController } from './push.controller';
import { ClientsModule, Transport } from '@nestjs/microservices';
import { PUSH_PACKAGE_NAME, PUSH_SERVICE_NAME } from './push.pb';
import { ConfigModule, ConfigService } from '@nestjs/config';

@Module({
  imports: [
    ClientsModule.registerAsync([
      {
        imports: [ConfigModule],
        name: PUSH_SERVICE_NAME,
        useFactory: async (configServie: ConfigService) => ({
          transport: Transport.GRPC,
          options: {
            url: configServie.getOrThrow('PUSH_URL'),
            package: PUSH_PACKAGE_NAME,
            protoPath:
              'node_modules/yurineko-microservice-proto/proto/push.proto',
          },
        }),
        inject: [ConfigService],
      },
    ]),
  ],
  controllers: [PushController],
  providers: [PushService],
})
export class PushModule {}
