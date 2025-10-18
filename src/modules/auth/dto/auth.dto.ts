// login.dto.ts
import { ApiProperty } from '@nestjs/swagger/dist/decorators';

export class AuthDto {
  @ApiProperty()
  username: string;

  @ApiProperty()
  password: string;
}
