// auth.service.ts
import { Injectable, UnauthorizedException } from '@nestjs/common';
import { JwtService } from '@nestjs/jwt';
import { PrismaService } from 'src/prisma/prisma.service';
import * as bcrypt from 'bcrypt';
import { User } from './type/type';

@Injectable()
export class AuthService {
  constructor(
    private readonly prisma: PrismaService,
    private readonly jwtService: JwtService,
  ) {}

  async validateUser(username: string, password: string): Promise<User> {
    // 1. Tìm user
    // eslint-disable-next-line @typescript-eslint/no-unsafe-assignment, @typescript-eslint/no-unsafe-call
    const user: User | null = await this.prisma.

    // 2. Không tìm thấy hoặc sai pass => báo lỗi
    if (!user || !(await bcrypt.compare(password, user.password))) {
      throw new UnauthorizedException('Sai tài khoản hoặc mật khẩu');
    }

    // 3. Trả user (có thể bỏ password trước khi trả)
    return user;
  }

  async login(user: User) {
    // 1. Tạo payload
    const payload = {
      sub: user.id,
      username: user.username,
    };

    // 2. Ký token
    const token = this.jwtService.sign(payload);

    // 3. Trả token
    return {
      access_token: token,
      user: {
        id: user.id,
        username: user.username,
      },
    };
  }
}

