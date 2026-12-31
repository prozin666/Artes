-- ======================
-- PIXEL PAINTER PRO (V5.3 - SUPORTE 16x16 + 32x32 DINÂMICO)
-- ======================

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Variáveis dinâmicas (agora mudam conforme a arte)
local currentGRID = 32
local currentTOTAL = 1024

-- ⬇⬇⬇ SLOTS (BOT EDITA AQUI) ⬇⬇⬇
local ARTS = {
    {
        name = "Exemplo Base (32x32)",
        playlist = "Todas",
        map = [[
Pixel 1 (0,0) = FF0000 | ...
        ]]
    },
    {
        name = "Duo",
        playlist = "Memes",
        map = [[
Pixel 1 (0,0) = FEFEFE | Pixel 2 (1,0) = FDFDFD | Pixel 3 (2,0) = FEFEFE | Pixel 4 (3,0) = FEFEFE | Pixel 5 (4,0) = FEFEFE | Pixel 6 (5,0) = FEFEFE | Pixel 7 (6,0) = FEFEFE | Pixel 8 (7,0) = FDFDFD | Pixel 9 (8,0) = FEFEFE | Pixel 10 (9,0) = FEFEFE | Pixel 11 (10,0) = FDFDFD | Pixel 12 (11,0) = FEFEFE | Pixel 13 (12,0) = FEFEFE | Pixel 14 (13,0) = FEFEFD | Pixel 15 (14,0) = FEFEFE | Pixel 16 (15,0) = FEFEFE | Pixel 17 (16,0) = FEFEFE | Pixel 18 (17,0) = FEFEFE | Pixel 19 (18,0) = FEFEFE | Pixel 20 (19,0) = FEFEFE | Pixel 21 (20,0) = FEFEFD | Pixel 22 (21,0) = FEFEFE | Pixel 23 (22,0) = FEFEFE | Pixel 24 (23,0) = FEFEFE | Pixel 25 (24,0) = FEFEFE | Pixel 26 (25,0) = FEFEFE | Pixel 27 (26,0) = FEFEFE | Pixel 28 (27,0) = FEFEFE | Pixel 29 (28,0) = FEFEFE | Pixel 30 (29,0) = FEFEFE | Pixel 31 (30,0) = FEFEFE | Pixel 32 (31,0) = FEFEFE
Pixel 33 (0,1) = FEFEFE | Pixel 34 (1,1) = FEFEFD | Pixel 35 (2,1) = FEFEFD | Pixel 36 (3,1) = FEFEFE | Pixel 37 (4,1) = FEFEFD | Pixel 38 (5,1) = FEFEFD | Pixel 39 (6,1) = FEFEFD | Pixel 40 (7,1) = FEFEFD | Pixel 41 (8,1) = FEFEFE | Pixel 42 (9,1) = FEFEFE | Pixel 43 (10,1) = FEFEFE | Pixel 44 (11,1) = FEFEFE | Pixel 45 (12,1) = FEFEFD | Pixel 46 (13,1) = FEFEFD | Pixel 47 (14,1) = FDFDFC | Pixel 48 (15,1) = FEFEFD | Pixel 49 (16,1) = FEFEFD | Pixel 50 (17,1) = FEFEFD | Pixel 51 (18,1) = FEFEFD | Pixel 52 (19,1) = FEFEFE | Pixel 53 (20,1) = FDFDFD | Pixel 54 (21,1) = FEFEFE | Pixel 55 (22,1) = FDFDFD | Pixel 56 (23,1) = FEFEFE | Pixel 57 (24,1) = FEFEFD | Pixel 58 (25,1) = FEFEFD | Pixel 59 (26,1) = FEFEFD | Pixel 60 (27,1) = FEFEFD | Pixel 61 (28,1) = FEFEFE | Pixel 62 (29,1) = FEFEFE | Pixel 63 (30,1) = FEFEFD | Pixel 64 (31,1) = FEFEFE
Pixel 65 (0,2) = FDFDFD | Pixel 66 (1,2) = FEFEFC | Pixel 67 (2,2) = FEFEFD | Pixel 68 (3,2) = FDFDFD | Pixel 69 (4,2) = FEFEFE | Pixel 70 (5,2) = FEFEFD | Pixel 71 (6,2) = FDFDFD | Pixel 72 (7,2) = FEFEFE | Pixel 73 (8,2) = 010000 | Pixel 74 (9,2) = 000000 | Pixel 75 (10,2) = 000000 | Pixel 76 (11,2) = 000000 | Pixel 77 (12,2) = FDFDFD | Pixel 78 (13,2) = FEFEFE | Pixel 79 (14,2) = FEFEFE | Pixel 80 (15,2) = FDFDFC | Pixel 81 (16,2) = FEFEFE | Pixel 82 (17,2) = FEFEFE | Pixel 83 (18,2) = 010000 | Pixel 84 (19,2) = 000000 | Pixel 85 (20,2) = 50F207 | Pixel 86 (21,2) = 50F60A | Pixel 87 (22,2) = 50F60A | Pixel 88 (23,2) = 50F50B | Pixel 89 (24,2) = 010000 | Pixel 90 (25,2) = ECEAEC | Pixel 91 (26,2) = FEFEFC | Pixel 92 (27,2) = FDFDFC | Pixel 93 (28,2) = FEFEFE | Pixel 94 (29,2) = FEFEFE | Pixel 95 (30,2) = FEFEFD | Pixel 96 (31,2) = FEFEFE
Pixel 97 (0,3) = FEFEFE | Pixel 98 (1,3) = FEFEFE | Pixel 99 (2,3) = FEFEFD | Pixel 100 (3,3) = FEFEFD | Pixel 101 (4,3) = FEFEFD | Pixel 102 (5,3) = FEFEFD | Pixel 103 (6,3) = FEFEFE | Pixel 104 (7,3) = 000000 | Pixel 105 (8,3) = 10B616 | Pixel 106 (9,3) = 21C60D | Pixel 107 (10,3) = 26C80B | Pixel 108 (11,3) = 28CA0B | Pixel 109 (12,3) = 000000 | Pixel 110 (13,3) = 000000 | Pixel 111 (14,3) = 030303 | Pixel 112 (15,3) = FDFDFD | Pixel 113 (16,3) = FDFDFD | Pixel 114 (17,3) = 000000 | Pixel 115 (18,3) = 36DA0A | Pixel 116 (19,3) = 3EE00A | Pixel 117 (20,3) = 48EC09 | Pixel 118 (21,3) = 47EA08 | Pixel 119 (22,3) = 4BEB09 | Pixel 120 (23,3) = 4CED09 | Pixel 121 (24,3) = 50F10A | Pixel 122 (25,3) = 104804 | Pixel 123 (26,3) = FEFDFD | Pixel 124 (27,3) = FEFEFD | Pixel 125 (28,3) = FEFEFE | Pixel 126 (29,3) = FDFDFD | Pixel 127 (30,3) = FEFEFD | Pixel 128 (31,3) = FEFEFE
Pixel 129 (0,4) = FEFEFE | Pixel 130 (1,4) = FEFEFD | Pixel 131 (2,4) = FEFEFD | Pixel 132 (3,4) = FEFEFE | Pixel 133 (4,4) = FEFEFE | Pixel 134 (5,4) = FFFFFF | Pixel 135 (6,4) = 010101 | Pixel 136 (7,4) = 11B71B | Pixel 137 (8,4) = 11B816 | Pixel 138 (9,4) = 26C70A | Pixel 139 (10,4) = 25C70B | Pixel 140 (11,4) = 26C70B | Pixel 141 (12,4) = 27C80C | Pixel 142 (13,4) = 29C90C | Pixel 143 (14,4) = 28D105 | Pixel 144 (15,4) = 010101 | Pixel 145 (16,4) = 040403 | Pixel 146 (17,4) = 2FD00B | Pixel 147 (18,4) = 33D509 | Pixel 148 (19,4) = 3BDC07 | Pixel 149 (20,4) = 49EA09 | Pixel 150 (21,4) = 48EA09 | Pixel 151 (22,4) = 48EA09 | Pixel 152 (23,4) = 4AEB09 | Pixel 153 (24,4) = 4AEB09 | Pixel 154 (25,4) = 4AEE08 | Pixel 155 (26,4) = 000000 | Pixel 156 (27,4) = FEFEFE | Pixel 157 (28,4) = FEFEFD | Pixel 158 (29,4) = FEFEFE | Pixel 159 (30,4) = FEFEFE | Pixel 160 (31,4) = FEFEFE
Pixel 161 (0,5) = FEFEFE | Pixel 162 (1,5) = FEFEFD | Pixel 163 (2,5) = FEFEFE | Pixel 164 (3,5) = FDFDFD | Pixel 165 (4,5) = FEFEFE | Pixel 166 (5,5) = 000000 | Pixel 167 (6,5) = 0EB420 | Pixel 168 (7,5) = 11B717 | Pixel 169 (8,5) = 25C70D | Pixel 170 (9,5) = 25C70B | Pixel 171 (10,5) = 26C70C | Pixel 172 (11,5) = 26C70B | Pixel 173 (12,5) = 26C80B | Pixel 174 (13,5) = 029422 | Pixel 175 (14,5) = 039322 | Pixel 176 (15,5) = 02931F | Pixel 177 (16,5) = 2DCD0A | Pixel 178 (17,5) = 2ED00A | Pixel 179 (18,5) = 33D40A | Pixel 180 (19,5) = 49EA08 | Pixel 181 (20,5) = 48EA08 | Pixel 182 (21,5) = 48E909 | Pixel 183 (22,5) = 49EA0A | Pixel 184 (23,5) = 47E909 | Pixel 185 (24,5) = 46E807 | Pixel 186 (25,5) = A8FB21 | Pixel 187 (26,5) = 44EB06 | Pixel 188 (27,5) = 000000 | Pixel 189 (28,5) = FEFEFE | Pixel 190 (29,5) = FEFEFE | Pixel 191 (30,5) = FEFEFD | Pixel 192 (31,5) = FEFEFE
Pixel 193 (0,6) = FEFEFE | Pixel 194 (1,6) = FEFEFE | Pixel 195 (2,6) = FEFEFE | Pixel 196 (3,6) = FEFEFE | Pixel 197 (4,6) = FEFEFE | Pixel 198 (5,6) = 000000 | Pixel 199 (6,6) = 09B120 | Pixel 200 (7,6) = 11B717 | Pixel 201 (8,6) = 27C80B | Pixel 202 (9,6) = 26C80B | Pixel 203 (10,6) = 26C70B | Pixel 204 (11,6) = 26C70A | Pixel 205 (12,6) = 26C70B | Pixel 206 (13,6) = 27C80B | Pixel 207 (14,6) = 28C80C | Pixel 208 (15,6) = 2ACA0C | Pixel 209 (16,6) = 2ACB0B | Pixel 210 (17,6) = 2DCE0A | Pixel 211 (18,6) = 4BEA08 | Pixel 212 (19,6) = 4AEB08 | Pixel 213 (20,6) = 48EA09 | Pixel 214 (21,6) = 47EA09 | Pixel 215 (22,6) = 46E909 | Pixel 216 (23,6) = A8FB21 | Pixel 217 (24,6) = 42E607 | Pixel 218 (25,6) = AAFB21 | Pixel 219 (26,6) = A9FB21 | Pixel 220 (27,6) = 000000 | Pixel 221 (28,6) = FEFEFE | Pixel 222 (29,6) = FEFEFE | Pixel 223 (30,6) = FEFEFD | Pixel 224 (31,6) = FEFEFE
Pixel 225 (0,7) = FEFEFE | Pixel 226 (1,7) = FEFEFD | Pixel 227 (2,7) = FEFEFE | Pixel 228 (3,7) = FEFEFE | Pixel 229 (4,7) = FEFEFE | Pixel 230 (5,7) = 000000 | Pixel 231 (6,7) = 08AE22 | Pixel 232 (7,7) = 10B616 | Pixel 233 (8,7) = 28C90B | Pixel 234 (9,7) = 25C90B | Pixel 235 (10,7) = 26C70B | Pixel 236 (11,7) = 27C80B | Pixel 237 (12,7) = 26C80B | Pixel 238 (13,7) = 25C80A | Pixel 239 (14,7) = 27C90B | Pixel 240 (15,7) = 2ACA0B | Pixel 241 (16,7) = 2ACB0B | Pixel 242 (17,7) = 2BCE0A | Pixel 243 (18,7) = 4BEB07 | Pixel 244 (19,7) = 4AEB09 | Pixel 245 (20,7) = 49EA09 | Pixel 246 (21,7) = 46E908 | Pixel 247 (22,7) = 44E808 | Pixel 248 (23,7) = A9FB20 | Pixel 249 (24,7) = AAFB22 | Pixel 250 (25,7) = AAFB21 | Pixel 251 (26,7) = AAFB21 | Pixel 252 (27,7) = A7FB1D | Pixel 253 (28,7) = 000000 | Pixel 254 (29,7) = FEFEFE | Pixel 255 (30,7) = FEFEFD | Pixel 256 (31,7) = FEFEFE
Pixel 257 (0,8) = FEFEFE | Pixel 258 (1,8) = FEFEFE | Pixel 259 (2,8) = FEFEFD | Pixel 260 (3,8) = FEFEFD | Pixel 261 (4,8) = FEFEFE | Pixel 262 (5,8) = 000000 | Pixel 263 (6,8) = 07AD23 | Pixel 264 (7,8) = 10B716 | Pixel 265 (8,8) = 26C80B | Pixel 266 (9,8) = 25C70A | Pixel 267 (10,8) = 26C70B | Pixel 268 (11,8) = 26C70A | Pixel 269 (12,8) = 27C80A | Pixel 270 (13,8) = 26C70A | Pixel 271 (14,8) = 28C80C | Pixel 272 (15,8) = 29C90C | Pixel 273 (16,8) = 2BCB0A | Pixel 274 (17,8) = 2ACB09 | Pixel 275 (18,8) = 4BEB07 | Pixel 276 (19,8) = 49EA07 | Pixel 277 (20,8) = 48EA08 | Pixel 278 (21,8) = 47E908 | Pixel 279 (22,8) = AAFB21 | Pixel 280 (23,8) = A9FB21 | Pixel 281 (24,8) = A7FB20 | Pixel 282 (25,8) = A9FB22 | Pixel 283 (26,8) = ABFB21 | Pixel 284 (27,8) = A7FC20 | Pixel 285 (28,8) = 000000 | Pixel 286 (29,8) = FEFEFE | Pixel 287 (30,8) = FEFEFD | Pixel 288 (31,8) = FEFEFE
Pixel 289 (0,9) = FEFEFE | Pixel 290 (1,9) = FEFEFE | Pixel 291 (2,9) = FDFDFD | Pixel 292 (3,9) = FEFEFD | Pixel 293 (4,9) = FEFEFE | Pixel 294 (5,9) = 000000 | Pixel 295 (6,9) = 06AB22 | Pixel 296 (7,9) = 10B516 | Pixel 297 (8,9) = 26C80B | Pixel 298 (9,9) = 26C70A | Pixel 299 (10,9) = 25C60A | Pixel 300 (11,9) = 26C70A | Pixel 301 (12,9) = 26C70A | Pixel 302 (13,9) = 25C70A | Pixel 303 (14,9) = 27C70C | Pixel 304 (15,9) = 28C80B | Pixel 305 (16,9) = 2AC90B | Pixel 306 (17,9) = 2BCB0A | Pixel 307 (18,9) = 4BED07 | Pixel 308 (19,9) = 49EA07 | Pixel 309 (20,9) = 48EA07 | Pixel 310 (21,9) = 44EC08 | Pixel 311 (22,9) = A8FB20 | Pixel 312 (23,9) = A9FB21 | Pixel 313 (24,9) = A9FB22 | Pixel 314 (25,9) = A8FC23 | Pixel 315 (26,9) = A9FC21 | Pixel 316 (27,9) = A6FB20 | Pixel 317 (28,9) = 000000 | Pixel 318 (29,9) = FEFEFD | Pixel 319 (30,9) = FEFEFD | Pixel 320 (31,9) = FDFDFD
Pixel 321 (0,10) = FEFEFE | Pixel 322 (1,10) = FEFEFD | Pixel 323 (2,10) = FEFEFD | Pixel 324 (3,10) = FEFEFE | Pixel 325 (4,10) = FEFEFE | Pixel 326 (5,10) = 000000 | Pixel 327 (6,10) = 06AA22 | Pixel 328 (7,10) = 0FB517 | Pixel 329 (8,10) = 25C70B | Pixel 330 (9,10) = 26C70B | Pixel 331 (10,10) = 26C80B | Pixel 332 (11,10) = 25C70B | Pixel 333 (12,10) = 26C70B | Pixel 334 (13,10) = 25C70A | Pixel 335 (14,10) = 27C60C | Pixel 336 (15,10) = 29C90C | Pixel 337 (16,10) = 2AC90B | Pixel 338 (17,10) = 2ACB0A | Pixel 339 (18,10) = 4CED08 | Pixel 340 (19,10) = 4AEC08 | Pixel 341 (20,10) = 49EB08 | Pixel 342 (21,10) = 43EC07 | Pixel 343 (22,10) = A8FB22 | Pixel 344 (23,10) = 1EBE09 | Pixel 345 (24,10) = 1DBE0A | Pixel 346 (25,10) = 1BBE0B | Pixel 347 (26,10) = AAFB22 | Pixel 348 (27,10) = A8FB22 | Pixel 349 (28,10) = 59F907 | Pixel 350 (29,10) = F7F7F7 | Pixel 351 (30,10) = FEFEFD | Pixel 352 (31,10) = FEFEFE
Pixel 353 (0,11) = FEFEFE | Pixel 354 (1,11) = FEFEFD | Pixel 355 (2,11) = FEFEFD | Pixel 356 (3,11) = FEFEFD | Pixel 357 (4,11) = FEFEFE | Pixel 358 (5,11) = 000000 | Pixel 359 (6,11) = 05AA23 | Pixel 360 (7,11) = 0FB516 | Pixel 361 (8,11) = 26C70B | Pixel 362 (9,11) = 25C60A | Pixel 363 (10,11) = 26C70B | Pixel 364 (11,11) = 24C70A | Pixel 365 (12,11) = 25C70A | Pixel 366 (13,11) = 26C70B | Pixel 367 (14,11) = 26C60B | Pixel 368 (15,11) = 28CA0C | Pixel 369 (16,11) = 2BCA0C | Pixel 370 (17,11) = 2ACB09 | Pixel 371 (18,11) = 4CEC07 | Pixel 372 (19,11) = 4AEB08 | Pixel 373 (20,11) = 49EB08 | Pixel 374 (21,11) = 41EB06 | Pixel 375 (22,11) = AAFC22 | Pixel 376 (23,11) = ABFC23 | Pixel 377 (24,11) = AAFC22 | Pixel 378 (25,11) = AAFB22 | Pixel 379 (26,11) = AAFB22 | Pixel 380 (27,11) = A9FB22 | Pixel 381 (28,11) = A6FB1E | Pixel 382 (29,11) = F8F8F8 | Pixel 383 (30,11) = FEFEFD | Pixel 384 (31,11) = FEFEFE
Pixel 385 (0,12) = FEFEFE | Pixel 386 (1,12) = FEFEFE | Pixel 387 (2,12) = FEFEFD | Pixel 388 (3,12) = FEFEFC | Pixel 389 (4,12) = FEFEFE | Pixel 390 (5,12) = 000000 | Pixel 391 (6,12) = 05AA24 | Pixel 392 (7,12) = 0FB717 | Pixel 393 (8,12) = 26C70B | Pixel 394 (9,12) = 26C70B | Pixel 395 (10,12) = 25C60B | Pixel 396 (11,12) = 25C70A | Pixel 397 (12,12) = 26C80B | Pixel 398 (13,12) = 26C70B | Pixel 399 (14,12) = 27C90C | Pixel 400 (15,12) = 28C90C | Pixel 401 (16,12) = 2ACA0B | Pixel 402 (17,12) = 2BCC09 | Pixel 403 (18,12) = 4BEC08 | Pixel 404 (19,12) = 4BEC07 | Pixel 405 (20,12) = 49EB07 | Pixel 406 (21,12) = 43EB06 | Pixel 407 (22,12) = AAFC23 | Pixel 408 (23,12) = 181818 | Pixel 409 (24,12) = 181818 | Pixel 410 (25,12) = 181818 | Pixel 411 (26,12) = ADFA1E | Pixel 412 (27,12) = A8FA18 | Pixel 413 (28,12) = 030000 | Pixel 414 (29,12) = FFFFFF | Pixel 415 (30,12) = FEFEFE | Pixel 416 (31,12) = FEFEFE
Pixel 417 (0,13) = FEFEFE | Pixel 418 (1,13) = FEFEFD | Pixel 419 (2,13) = FEFEFE | Pixel 420 (3,13) = FEFEFE | Pixel 421 (4,13) = FEFEFE | Pixel 422 (5,13) = 000000 | Pixel 423 (6,13) = 05AA24 | Pixel 424 (7,13) = 0FB516 | Pixel 425 (8,13) = 27C60B | Pixel 426 (9,13) = 25C70B | Pixel 427 (10,13) = 25C60B | Pixel 428 (11,13) = 24C60A | Pixel 429 (12,13) = 26C80B | Pixel 430 (13,13) = 26C70B | Pixel 431 (14,13) = 26C70C | Pixel 432 (15,13) = 27C80B | Pixel 433 (16,13) = 2BCA0C | Pixel 434 (17,13) = 29CD09 | Pixel 435 (18,13) = 4BED07 | Pixel 436 (19,13) = 4BEC08 | Pixel 437 (20,13) = 4BEC08 | Pixel 438 (21,13) = 45EC06 | Pixel 439 (22,13) = A9FC22 | Pixel 440 (23,13) = FDFDFD | Pixel 441 (24,13) = 191818 | Pixel 442 (25,13) = 191918 | Pixel 443 (26,13) = FDFDFD | Pixel 444 (27,13) = FEFEFE | Pixel 445 (28,13) = 32CF09 | Pixel 446 (29,13) = 060701 | Pixel 447 (30,13) = FEFEFE | Pixel 448 (31,13) = FEFEFE
Pixel 449 (0,14) = FEFEFE | Pixel 450 (1,14) = FEFEFD | Pixel 451 (2,14) = FEFEFD | Pixel 452 (3,14) = FEFEFD | Pixel 453 (4,14) = FEFEFD | Pixel 454 (5,14) = 000000 | Pixel 455 (6,14) = 05AA26 | Pixel 456 (7,14) = 10B616 | Pixel 457 (8,14) = 28C80C | Pixel 458 (9,14) = 26C60B | Pixel 459 (10,14) = 26C70B | Pixel 460 (11,14) = 26C70A | Pixel 461 (12,14) = 26C70B | Pixel 462 (13,14) = 26C70B | Pixel 463 (14,14) = 26C70B | Pixel 464 (15,14) = 27C80C | Pixel 465 (16,14) = 2ACA0B | Pixel 466 (17,14) = 2ACC0A | Pixel 467 (18,14) = 4DED08 | Pixel 468 (19,14) = 4BEC07 | Pixel 469 (20,14) = 4BEC08 | Pixel 470 (21,14) = 43EC06 | Pixel 471 (22,14) = AAFB22 | Pixel 472 (23,14) = FEFDFF | Pixel 473 (24,14) = 232022 | Pixel 474 (25,14) = 222223 | Pixel 475 (26,14) = FEFEFE | Pixel 476 (27,14) = FEFEFE | Pixel 477 (28,14) = 3BDB08 | Pixel 478 (29,14) = FEC403 | Pixel 479 (30,14) = FDC604 | Pixel 480 (31,14) = 000000
Pixel 481 (0,15) = FEFEFE | Pixel 482 (1,15) = FEFEFD | Pixel 483 (2,15) = FEFEFD | Pixel 484 (3,15) = FEFEFD | Pixel 485 (4,15) = 020000 | Pixel 486 (5,15) = 02A72B | Pixel 487 (6,15) = 04A72D | Pixel 488 (7,15) = 0FB516 | Pixel 489 (8,15) = 28C70B | Pixel 490 (9,15) = 27C70B | Pixel 491 (10,15) = 29C80B | Pixel 492 (11,15) = 28C80A | Pixel 493 (12,15) = 27C80B | Pixel 494 (13,15) = 27C70B | Pixel 495 (14,15) = 28C90C | Pixel 496 (15,15) = 29C90C | Pixel 497 (16,15) = 2CCB0B | Pixel 498 (17,15) = 2BCC0A | Pixel 499 (18,15) = 4DED07 | Pixel 500 (19,15) = 4CED08 | Pixel 501 (20,15) = 4BEB09 | Pixel 502 (21,15) = 47EC07 | Pixel 503 (22,15) = ABFB22 | Pixel 504 (23,15) = A9FB21 | Pixel 505 (24,15) = AAFB21 | Pixel 506 (25,15) = ABFC21 | Pixel 507 (26,15) = B8FD3B | Pixel 508 (27,15) = FEFEFE | Pixel 509 (28,15) = 41E107 | Pixel 510 (29,15) = FDC302 | Pixel 511 (30,15) = FDC402 | Pixel 512 (31,15) = 010101
Pixel 513 (0,16) = FEFEFE | Pixel 514 (1,16) = FEFEFD | Pixel 515 (2,16) = FEFEFE | Pixel 516 (3,16) = 000000 | Pixel 517 (4,16) = 15BE1B | Pixel 518 (5,16) = 1AC017 | Pixel 519 (6,16) = 5BF00C | Pixel 520 (7,16) = 59F10C | Pixel 521 (8,16) = 25C90E | Pixel 522 (9,16) = 049924 | Pixel 523 (10,16) = 039B24 | Pixel 524 (11,16) = 29C90B | Pixel 525 (12,16) = 27C70C | Pixel 526 (13,16) = 28C80C | Pixel 527 (14,16) = 29C80C | Pixel 528 (15,16) = 2BCA0B | Pixel 529 (16,16) = 2ECC0B | Pixel 530 (17,16) = 2DCC0A | Pixel 531 (18,16) = 4DEE07 | Pixel 532 (19,16) = 4DED08 | Pixel 533 (20,16) = 4CED08 | Pixel 534 (21,16) = 4BED07 | Pixel 535 (22,16) = ABFC23 | Pixel 536 (23,16) = ABFB21 | Pixel 537 (24,16) = AAFB20 | Pixel 538 (25,16) = ABFB20 | Pixel 539 (26,16) = ABFB23 | Pixel 540 (27,16) = A9FC24 | Pixel 541 (28,16) = 4AEE08 | Pixel 542 (29,16) = FC6703 | Pixel 543 (30,16) = 010000 | Pixel 544 (31,16) = FEFEFE
Pixel 545 (0,17) = FEFEFD | Pixel 546 (1,17) = FEFEFE | Pixel 547 (2,17) = 030000 | Pixel 548 (3,17) = 15BB1F | Pixel 549 (4,17) = 15BC1E | Pixel 550 (5,17) = 5CF10B | Pixel 551 (6,17) = 5BF10C | Pixel 552 (7,17) = 5BF20E | Pixel 553 (8,17) = 50E909 | Pixel 554 (9,17) = 029826 | Pixel 555 (10,17) = 29CB0D | Pixel 556 (11,17) = 27C90D | Pixel 557 (12,17) = 70F90F | Pixel 558 (13,17) = 6EF80E | Pixel 559 (14,17) = 6EF80E | Pixel 560 (15,17) = 2DCB0C | Pixel 561 (16,17) = 2FCE0B | Pixel 562 (17,17) = 30D00A | Pixel 563 (18,17) = 4EEE07 | Pixel 564 (19,17) = 4CEE08 | Pixel 565 (20,17) = 4DED08 | Pixel 566 (21,17) = 4EED08 | Pixel 567 (22,17) = 4DEE08 | Pixel 568 (23,17) = 4CEC07 | Pixel 569 (24,17) = ABFB20 | Pixel 570 (25,17) = ABFB21 | Pixel 571 (26,17) = 4EF005 | Pixel 572 (27,17) = 4CEF05 | Pixel 573 (28,17) = 4CEF06 | Pixel 574 (29,17) = B3B1B5 | Pixel 575 (30,17) = FDFDFD | Pixel 576 (31,17) = FEFEFE
Pixel 577 (0,18) = FEFEFE | Pixel 578 (1,18) = 030302 | Pixel 579 (2,18) = 0EB822 | Pixel 580 (3,18) = 14BE1E | Pixel 581 (4,18) = 5DF30C | Pixel 582 (5,18) = 5DF10C | Pixel 583 (6,18) = 5CF20D | Pixel 584 (7,18) = 5CF00D | Pixel 585 (8,18) = 1EBF10 | Pixel 586 (9,18) = 1CBD0D | Pixel 587 (10,18) = 47EA0A | Pixel 588 (11,18) = 73F80D | Pixel 589 (12,18) = 72F80E | Pixel 590 (13,18) = 70F80C | Pixel 591 (14,18) = 71F80E | Pixel 592 (15,18) = 70F80C | Pixel 593 (16,18) = 32D20A | Pixel 594 (17,18) = 32D20A | Pixel 595 (18,18) = 4DEF06 | Pixel 596 (19,18) = 4DEE07 | Pixel 597 (20,18) = 4EEE07 | Pixel 598 (21,18) = 4FEE08 | Pixel 599 (22,18) = 50EF08 | Pixel 600 (23,18) = 50F007 | Pixel 601 (24,18) = 4EEF07 | Pixel 602 (25,18) = 4EF007 | Pixel 603 (26,18) = 4EF007 | Pixel 604 (27,18) = 4FF108 | Pixel 605 (28,18) = 4CF005 | Pixel 606 (29,18) = C5C4C8 | Pixel 607 (30,18) = FEFEFD | Pixel 608 (31,18) = FEFEFE
Pixel 609 (0,19) = FEFEFE | Pixel 610 (1,19) = 010401 | Pixel 611 (2,19) = 0EB823 | Pixel 612 (3,19) = 43E70B | Pixel 613 (4,19) = 62F30D | Pixel 614 (5,19) = 60F20D | Pixel 615 (6,19) = 16BA0C | Pixel 616 (7,19) = 1BBC0F | Pixel 617 (8,19) = 1DBE10 | Pixel 618 (9,19) = 3BE40B | Pixel 619 (10,19) = 45E90A | Pixel 620 (11,19) = 76F90E | Pixel 621 (12,19) = 73F80C | Pixel 622 (13,19) = 35DD09 | Pixel 623 (14,19) = 37DB0B | Pixel 624 (15,19) = 3CDF0A | Pixel 625 (16,19) = 36DA0A | Pixel 626 (17,19) = 35DA08 | Pixel 627 (18,19) = 4FEE07 | Pixel 628 (19,19) = 4DED09 | Pixel 629 (20,19) = 1DC20C | Pixel 630 (21,19) = 2CCF09 | Pixel 631 (22,19) = 52EF09 | Pixel 632 (23,19) = 51F108 | Pixel 633 (24,19) = 51F108 | Pixel 634 (25,19) = 50F008 | Pixel 635 (26,19) = 4FEF07 | Pixel 636 (27,19) = 50F207 | Pixel 637 (28,19) = 50F206 | Pixel 638 (29,19) = CCCBCF | Pixel 639 (30,19) = FEFEFD | Pixel 640 (31,19) = FEFEFE
Pixel 641 (0,20) = FEFEFE | Pixel 642 (1,20) = 000300 | Pixel 643 (2,20) = 1DC515 | Pixel 644 (3,20) = 42E70A | Pixel 645 (4,20) = 65F40C | Pixel 646 (5,20) = 61F20E | Pixel 647 (6,20) = 18BD0E | Pixel 648 (7,20) = 1ABC0F | Pixel 649 (8,20) = 1DBD10 | Pixel 650 (9,20) = 25CA0A | Pixel 651 (10,20) = 48EA09 | Pixel 652 (11,20) = 3AE60B | Pixel 653 (12,20) = 32D40B | Pixel 654 (13,20) = 38DB0B | Pixel 655 (14,20) = 3CDE09 | Pixel 656 (15,20) = 41E309 | Pixel 657 (16,20) = 46E909 | Pixel 658 (17,20) = 4DED08 | Pixel 659 (18,20) = 4EEF08 | Pixel 660 (19,20) = 4DEE08 | Pixel 661 (20,20) = 1CC10B | Pixel 662 (21,20) = 1CC10B | Pixel 663 (22,20) = 52F207 | Pixel 664 (23,20) = 50F107 | Pixel 665 (24,20) = 4FF006 | Pixel 666 (25,20) = 50F007 | Pixel 667 (26,20) = 4FF108 | Pixel 668 (27,20) = 1BC409 | Pixel 669 (28,20) = 4EF107 | Pixel 670 (29,20) = CAC9CD | Pixel 671 (30,20) = FEFEFD | Pixel 672 (31,20) = FDFDFD
Pixel 673 (0,21) = FDFDFD | Pixel 674 (1,21) = 000401 | Pixel 675 (2,21) = 1CBF15 | Pixel 676 (3,21) = 43E709 | Pixel 677 (4,21) = 42E709 | Pixel 678 (5,21) = 40E60A | Pixel 679 (6,21) = 19BB0D | Pixel 680 (7,21) = 1ABD10 | Pixel 681 (8,21) = 1BBC0F | Pixel 682 (9,21) = 2AC90D | Pixel 683 (10,21) = 2CCC0D | Pixel 684 (11,21) = 2FD10C | Pixel 685 (12,21) = 34D60B | Pixel 686 (13,21) = 3ADC09 | Pixel 687 (14,21) = 3FE10A | Pixel 688 (15,21) = 45E809 | Pixel 689 (16,21) = 4CEC0A | Pixel 690 (17,21) = 4EED09 | Pixel 691 (18,21) = 4FEE09 | Pixel 692 (19,21) = 4EEE08 | Pixel 693 (20,21) = 1DC10B | Pixel 694 (21,21) = 1DC10A | Pixel 695 (22,21) = 52F306 | Pixel 696 (23,21) = 51F107 | Pixel 697 (24,21) = 50F106 | Pixel 698 (25,21) = 51F108 | Pixel 699 (26,21) = 1CC308 | Pixel 700 (27,21) = 9FFC1E | Pixel 701 (28,21) = A1FB1C | Pixel 702 (29,21) = CFCED2 | Pixel 703 (30,21) = FEFEFD | Pixel 704 (31,21) = FEFEFE
Pixel 705 (0,22) = FEFEFE | Pixel 706 (1,22) = 000402 | Pixel 707 (2,22) = 1DC216 | Pixel 708 (3,22) = 44E809 | Pixel 709 (4,22) = 43E80A | Pixel 710 (5,22) = 42E70A | Pixel 711 (6,22) = 1ABC0E | Pixel 712 (7,22) = 1ABC0F | Pixel 713 (8,22) = 1BBD10 | Pixel 714 (9,22) = 2ACA0D | Pixel 715 (10,22) = 2BCC0C | Pixel 716 (11,22) = 30D10C | Pixel 717 (12,22) = 35D60A | Pixel 718 (13,22) = 3DDE0B | Pixel 719 (14,22) = 41E20A | Pixel 720 (15,22) = 49E909 | Pixel 721 (16,22) = 4EED09 | Pixel 722 (17,22) = 4EED08 | Pixel 723 (18,22) = 4FEE08 | Pixel 724 (19,22) = 4EEE08 | Pixel 725 (20,22) = 1DC10B | Pixel 726 (21,22) = 1DC20B | Pixel 727 (22,22) = 53F307 | Pixel 728 (23,22) = 51F108 | Pixel 729 (24,22) = 51F007 | Pixel 730 (25,22) = 50F109 | Pixel 731 (26,22) = 1DC109 | Pixel 732 (27,22) = A2FB1F | Pixel 733 (28,22) = A1FB1C | Pixel 734 (29,22) = C8C8CB | Pixel 735 (30,22) = FEFEFD | Pixel 736 (31,22) = FEFEFE
Pixel 737 (0,23) = FEFEFE | Pixel 738 (1,23) = 000301 | Pixel 739 (2,23) = 05AB2A | Pixel 740 (3,23) = 45E80A | Pixel 741 (4,23) = 43E70B | Pixel 742 (5,23) = 26D20B | Pixel 743 (6,23) = 1ABC0E | Pixel 744 (7,23) = 19BC0F | Pixel 745 (8,23) = 1BBB10 | Pixel 746 (9,23) = 29C90C | Pixel 747 (10,23) = 2BCB0C | Pixel 748 (11,23) = 2FD00B | Pixel 749 (12,23) = 35D70A | Pixel 750 (13,23) = 3CDD09 | Pixel 751 (14,23) = 42E30A | Pixel 752 (15,23) = 49E909 | Pixel 753 (16,23) = 4EEC09 | Pixel 754 (17,23) = 4DEC08 | Pixel 755 (18,23) = 4FEE08 | Pixel 756 (19,23) = 4DEF08 | Pixel 757 (20,23) = 1DC10A | Pixel 758 (21,23) = 1DC20A | Pixel 759 (22,23) = 50F206 | Pixel 760 (23,23) = 52F009 | Pixel 761 (24,23) = 51F108 | Pixel 762 (25,23) = 53F30A | Pixel 763 (26,23) = 1FC50A | Pixel 764 (27,23) = 4FF007 | Pixel 765 (28,23) = 285C03 | Pixel 766 (29,23) = FFFFFF | Pixel 767 (30,23) = FEFEFD | Pixel 768 (31,23) = FEFEFE
Pixel 769 (0,24) = FEFEFE | Pixel 770 (1,24) = 000000 | Pixel 771 (2,24) = 06AC2A | Pixel 772 (3,24) = 13BA1B | Pixel 773 (4,24) = 41E80B | Pixel 774 (5,24) = 29D30A | Pixel 775 (6,24) = 039227 | Pixel 776 (7,24) = 1BBD0E | Pixel 777 (8,24) = 1ABC11 | Pixel 778 (9,24) = 1BBB11 | Pixel 779 (10,24) = 2CCB0D | Pixel 780 (11,24) = 2FD00C | Pixel 781 (12,24) = 35D70A | Pixel 782 (13,24) = 3BDD0A | Pixel 783 (14,24) = 40E20A | Pixel 784 (15,24) = 46E80A | Pixel 785 (16,24) = 4AEC09 | Pixel 786 (17,24) = 4DEB09 | Pixel 787 (18,24) = 4FEE08 | Pixel 788 (19,24) = 4EEE07 | Pixel 789 (20,24) = 1CC109 | Pixel 790 (21,24) = 1DC20B | Pixel 791 (22,24) = 4FF008 | Pixel 792 (23,24) = 53F008 | Pixel 793 (24,24) = 1DBD0A | Pixel 794 (25,24) = 53F606 | Pixel 795 (26,24) = 50F007 | Pixel 796 (27,24) = 50F108 | Pixel 797 (28,24) = 000000 | Pixel 798 (29,24) = FEFEFD | Pixel 799 (30,24) = FEFEFD | Pixel 800 (31,24) = FDFDFD
Pixel 801 (0,25) = FEFEFD | Pixel 802 (1,25) = F7F7F7 | Pixel 803 (2,25) = 05AB29 | Pixel 804 (3,25) = 16BC19 | Pixel 805 (4,25) = 15BD19 | Pixel 806 (5,25) = 29D40B | Pixel 807 (6,25) = 029224 | Pixel 808 (7,25) = 1DC112 | Pixel 809 (8,25) = 1BBD10 | Pixel 810 (9,25) = 1BBD10 | Pixel 811 (10,25) = 1BBD10 | Pixel 812 (11,25) = 2ECE0B | Pixel 813 (12,25) = 31D30B | Pixel 814 (13,25) = 38DA0A | Pixel 815 (14,25) = 3DDF0A | Pixel 816 (15,25) = 43E60A | Pixel 817 (16,25) = 47E90B | Pixel 818 (17,25) = 4BEA09 | Pixel 819 (18,25) = 4EED08 | Pixel 820 (19,25) = 4DEE08 | Pixel 821 (20,25) = 1DC10A | Pixel 822 (21,25) = 1FC20C | Pixel 823 (22,25) = 47EB08 | Pixel 824 (23,25) = 1EC00A | Pixel 825 (24,25) = 1CC008 | Pixel 826 (25,25) = 4FEF08 | Pixel 827 (26,25) = 50F008 | Pixel 828 (27,25) = 010101 | Pixel 829 (28,25) = 000000 | Pixel 830 (29,25) = FEFEFC | Pixel 831 (30,25) = FEFEFD | Pixel 832 (31,25) = FEFEFE
Pixel 833 (0,26) = FEFEFE | Pixel 834 (1,26) = FEFEFD | Pixel 835 (2,26) = 010000 | Pixel 836 (3,26) = 08AE27 | Pixel 837 (4,26) = 13BA1B | Pixel 838 (5,26) = 13B81A | Pixel 839 (6,26) = 2AD10C | Pixel 840 (7,26) = 028F27 | Pixel 841 (8,26) = 12AB18 | Pixel 842 (9,26) = 19BC13 | Pixel 843 (10,26) = 17BC13 | Pixel 844 (11,26) = 16BF14 | Pixel 845 (12,26) = 33D30C | Pixel 846 (13,26) = 37D809 | Pixel 847 (14,26) = 3ADD0A | Pixel 848 (15,26) = 40E30A | Pixel 849 (16,26) = 45E809 | Pixel 850 (17,26) = 49E90A | Pixel 851 (18,26) = 4AEB0A | Pixel 852 (19,26) = 49EB09 | Pixel 853 (20,26) = 1DC10C | Pixel 854 (21,26) = 1BC10D | Pixel 855 (22,26) = 16BE0D | Pixel 856 (23,26) = 21C608 | Pixel 857 (24,26) = 4FEE09 | Pixel 858 (25,26) = 4BEC09 | Pixel 859 (26,26) = 010101 | Pixel 860 (27,26) = FB9601 | Pixel 861 (28,26) = FAB801 | Pixel 862 (29,26) = FFFFFF | Pixel 863 (30,26) = FEFEFD | Pixel 864 (31,26) = FEFEFE
Pixel 865 (0,27) = FEFEFE | Pixel 866 (1,27) = FEFEFD | Pixel 867 (2,27) = FDFDFD | Pixel 868 (3,27) = 000000 | Pixel 869 (4,27) = 04A72D | Pixel 870 (5,27) = 05AA2F | Pixel 871 (6,27) = 07AE28 | Pixel 872 (7,27) = 1DC319 | Pixel 873 (8,27) = 028E27 | Pixel 874 (9,27) = 16BD16 | Pixel 875 (10,27) = 14BA1C | Pixel 876 (11,27) = 13BB1B | Pixel 877 (12,27) = 23C811 | Pixel 878 (13,27) = 24C810 | Pixel 879 (14,27) = 25C90F | Pixel 880 (15,27) = 24C90F | Pixel 881 (16,27) = 25CA0E | Pixel 882 (17,27) = 25CB0E | Pixel 883 (18,27) = 1BBF13 | Pixel 884 (19,27) = 40E20C | Pixel 885 (20,27) = 40E20C | Pixel 886 (21,27) = 3DE10E | Pixel 887 (22,27) = 3ADD10 | Pixel 888 (23,27) = 34D70D | Pixel 889 (24,27) = 31D20F | Pixel 890 (25,27) = 030303 | Pixel 891 (26,27) = FB8B03 | Pixel 892 (27,27) = FDB602 | Pixel 893 (28,27) = FDBB02 | Pixel 894 (29,27) = 0E0801 | Pixel 895 (30,27) = FDFDFD | Pixel 896 (31,27) = FEFEFE
Pixel 897 (0,28) = FDFDFD | Pixel 898 (1,28) = FEFEFD | Pixel 899 (2,28) = FEFEFD | Pixel 900 (3,28) = FEFEFE | Pixel 901 (4,28) = 010000 | Pixel 902 (5,28) = 04A430 | Pixel 903 (6,28) = 04A431 | Pixel 904 (7,28) = 04A233 | Pixel 905 (8,28) = 04A132 | Pixel 906 (9,28) = 039028 | Pixel 907 (10,28) = 12B91B | Pixel 908 (11,28) = 11B91C | Pixel 909 (12,28) = 11B91D | Pixel 910 (13,28) = 11B91C | Pixel 911 (14,28) = 10B81B | Pixel 912 (15,28) = 11B81B | Pixel 913 (16,28) = 11B91A | Pixel 914 (17,28) = 11BA1A | Pixel 915 (18,28) = 13BB16 | Pixel 916 (19,28) = 12BA19 | Pixel 917 (20,28) = 12BA19 | Pixel 918 (21,28) = 13BA19 | Pixel 919 (22,28) = 14BA1A | Pixel 920 (23,28) = 12B718 | Pixel 921 (24,28) = 18B91A | Pixel 922 (25,28) = F47B03 | Pixel 923 (26,28) = FB9004 | Pixel 924 (27,28) = FDB402 | Pixel 925 (28,28) = FDB302 | Pixel 926 (29,28) = 201201 | Pixel 927 (30,28) = FEFEFE | Pixel 928 (31,28) = FEFEFE
Pixel 929 (0,29) = FEFEFE | Pixel 930 (1,29) = FEFEFC | Pixel 931 (2,29) = FEFEFD | Pixel 932 (3,29) = FEFEFD | Pixel 933 (4,29) = FEFEFE | Pixel 934 (5,29) = FDFCFC | Pixel 935 (6,29) = FDFDFD | Pixel 936 (7,29) = 000000 | Pixel 937 (8,29) = 000000 | Pixel 938 (9,29) = 000000 | Pixel 939 (10,29) = 000000 | Pixel 940 (11,29) = 000000 | Pixel 941 (12,29) = 000000 | Pixel 942 (13,29) = 000000 | Pixel 943 (14,29) = 000000 | Pixel 944 (15,29) = 000000 | Pixel 945 (16,29) = 000000 | Pixel 946 (17,29) = 000000 | Pixel 947 (18,29) = 000000 | Pixel 948 (19,29) = 000000 | Pixel 949 (20,29) = 000000 | Pixel 950 (21,29) = 000000 | Pixel 951 (22,29) = 000000 | Pixel 952 (23,29) = FEFEFE | Pixel 953 (24,29) = 010000 | Pixel 954 (25,29) = FD7205 | Pixel 955 (26,29) = FC8801 | Pixel 956 (27,29) = FC8D02 | Pixel 957 (28,29) = 000000 | Pixel 958 (29,29) = FEFEFE | Pixel 959 (30,29) = FEFEFD | Pixel 960 (31,29) = FEFEFE
Pixel 961 (0,30) = FEFEFE | Pixel 962 (1,30) = FEFEFE | Pixel 963 (2,30) = FEFEFD | Pixel 964 (3,30) = FEFEFD | Pixel 965 (4,30) = FEFEFD | Pixel 966 (5,30) = FEFEFE | Pixel 967 (6,30) = FEFEFE | Pixel 968 (7,30) = FEFEFD | Pixel 969 (8,30) = FEFEFE | Pixel 970 (9,30) = FEFEFE | Pixel 971 (10,30) = FEFEFE | Pixel 972 (11,30) = FEFEFE | Pixel 973 (12,30) = FEFEFE | Pixel 974 (13,30) = FEFEFE | Pixel 975 (14,30) = FEFEFE | Pixel 976 (15,30) = FEFEFE | Pixel 977 (16,30) = FEFEFE | Pixel 978 (17,30) = FEFEFE | Pixel 979 (18,30) = FEFEFE | Pixel 980 (19,30) = FEFEFE | Pixel 981 (20,30) = FEFEFE | Pixel 982 (21,30) = FEFEFE | Pixel 983 (22,30) = FEFEFE | Pixel 984 (23,30) = FEFEFE | Pixel 985 (24,30) = FDFDFD | Pixel 986 (25,30) = 000000 | Pixel 987 (26,30) = 000000 | Pixel 988 (27,30) = 000000 | Pixel 989 (28,30) = FDFDFD | Pixel 990 (29,30) = FEFEFC | Pixel 991 (30,30) = FEFEFE | Pixel 992 (31,30) = FEFEFE
Pixel 993 (0,31) = FEFEFE | Pixel 994 (1,31) = FEFEFE | Pixel 995 (2,31) = FEFEFD | Pixel 996 (3,31) = FEFEFD | Pixel 997 (4,31) = FEFEFE | Pixel 998 (5,31) = FEFEFD | Pixel 999 (6,31) = FEFEFE | Pixel 1000 (7,31) = FEFEFE | Pixel 1001 (8,31) = FEFEFE | Pixel 1002 (9,31) = FEFEFE | Pixel 1003 (10,31) = FEFEFE | Pixel 1004 (11,31) = FEFEFE | Pixel 1005 (12,31) = FEFEFD | Pixel 1006 (13,31) = FEFEFE | Pixel 1007 (14,31) = FEFEFD | Pixel 1008 (15,31) = FEFEFD | Pixel 1009 (16,31) = FEFEFD | Pixel 1010 (17,31) = FEFEFE | Pixel 1011 (18,31) = FEFEFE | Pixel 1012 (19,31) = FEFEFD | Pixel 1013 (20,31) = FEFEFE | Pixel 1014 (21,31) = FEFEFD | Pixel 1015 (22,31) = FEFEFE | Pixel 1016 (23,31) = FEFEFE | Pixel 1017 (24,31) = FEFEFE | Pixel 1018 (25,31) = FEFEFE | Pixel 1019 (26,31) = FEFEFE | Pixel 1020 (27,31) = FEFEFE | Pixel 1021 (28,31) = FEFEFD | Pixel 1022 (29,31) = FEFEFE | Pixel 1023 (30,31) = FEFEFE | Pixel 1024 (31,31) = FDFDFD
        ]]
    },
    {
        name = "Sherex",
        playlist = "Memes",
        map = [[
Pixel 1 (0,0) = 15222A | Pixel 2 (1,0) = 15222A | Pixel 3 (2,0) = 15222A | Pixel 4 (3,0) = 15222A | Pixel 5 (4,0) = 16232B | Pixel 6 (5,0) = 15222A | Pixel 7 (6,0) = 16232B | Pixel 8 (7,0) = 16232B | Pixel 9 (8,0) = 15222A | Pixel 10 (9,0) = 15222A | Pixel 11 (10,0) = 172228 | Pixel 12 (11,0) = 17212A | Pixel 13 (12,0) = 172228 | Pixel 14 (13,0) = 172228 | Pixel 15 (14,0) = 17212B | Pixel 16 (15,0) = 17212B | Pixel 17 (16,0) = 17212A | Pixel 18 (17,0) = 18222B | Pixel 19 (18,0) = 16232B | Pixel 20 (19,0) = 16232B | Pixel 21 (20,0) = 15222A | Pixel 22 (21,0) = 15222A | Pixel 23 (22,0) = 15222A | Pixel 24 (23,0) = 15222A | Pixel 25 (24,0) = 16232B | Pixel 26 (25,0) = 15222A | Pixel 27 (26,0) = 0E191F | Pixel 28 (27,0) = 15222A | Pixel 29 (28,0) = 0E191F | Pixel 30 (29,0) = 132028 | Pixel 31 (30,0) = 0E191F | Pixel 32 (31,0) = 15222A
Pixel 33 (0,1) = 15222A | Pixel 34 (1,1) = 15222A | Pixel 35 (2,1) = 15222A | Pixel 36 (3,1) = 16232B | Pixel 37 (4,1) = 16232B | Pixel 38 (5,1) = 15222A | Pixel 39 (6,1) = 15222A | Pixel 40 (7,1) = 16232B | Pixel 41 (8,1) = 15222A | Pixel 42 (9,1) = 192227 | Pixel 43 (10,1) = 7B5747 | Pixel 44 (11,1) = 7B5747 | Pixel 45 (12,1) = 7B5747 | Pixel 46 (13,1) = 7B5844 | Pixel 47 (14,1) = 7B5845 | Pixel 48 (15,1) = 7B5845 | Pixel 49 (16,1) = 7B5845 | Pixel 50 (17,1) = 795A46 | Pixel 51 (18,1) = 16232B | Pixel 52 (19,1) = 16232B | Pixel 53 (20,1) = 16232B | Pixel 54 (21,1) = 15222A | Pixel 55 (22,1) = 15222A | Pixel 56 (23,1) = 15222A | Pixel 57 (24,1) = 15222A | Pixel 58 (25,1) = 15222A | Pixel 59 (26,1) = 0E191F | Pixel 60 (27,1) = 15222A | Pixel 61 (28,1) = 0E191D | Pixel 62 (29,1) = 15222A | Pixel 63 (30,1) = 0E191F | Pixel 64 (31,1) = 15222A
Pixel 65 (0,2) = 15222A | Pixel 66 (1,2) = 15222A | Pixel 67 (2,2) = 15222A | Pixel 68 (3,2) = 15222A | Pixel 69 (4,2) = 15222A | Pixel 70 (5,2) = 16232B | Pixel 71 (6,2) = 16232B | Pixel 72 (7,2) = 16232B | Pixel 73 (8,2) = 192227 | Pixel 74 (9,2) = 7B5749 | Pixel 75 (10,2) = 7B5747 | Pixel 76 (11,2) = 7B5845 | Pixel 77 (12,2) = 795545 | Pixel 78 (13,2) = 4E3227 | Pixel 79 (14,2) = 4D3227 | Pixel 80 (15,2) = 795643 | Pixel 81 (16,2) = 4E3227 | Pixel 82 (17,2) = 4E3227 | Pixel 83 (18,2) = E7EAEF | Pixel 84 (19,2) = E7EAF1 | Pixel 85 (20,2) = 16232B | Pixel 86 (21,2) = 16232B | Pixel 87 (22,2) = 16232B | Pixel 88 (23,2) = 15222A | Pixel 89 (24,2) = 15222A | Pixel 90 (25,2) = 15222A | Pixel 91 (26,2) = 101920 | Pixel 92 (27,2) = 15222A | Pixel 93 (28,2) = 0E191D | Pixel 94 (29,2) = 15222A | Pixel 95 (30,2) = 0E191F | Pixel 96 (31,2) = 15222A
Pixel 97 (0,3) = 15222A | Pixel 98 (1,3) = 15222A | Pixel 99 (2,3) = 15222A | Pixel 100 (3,3) = 15222A | Pixel 101 (4,3) = 15222A | Pixel 102 (5,3) = 16232B | Pixel 103 (6,3) = 18222B | Pixel 104 (7,3) = EAE9F1 | Pixel 105 (8,3) = 7D5A47 | Pixel 106 (9,3) = 7C5745 | Pixel 107 (10,3) = 795643 | Pixel 108 (11,3) = 795643 | Pixel 109 (12,3) = 4E3227 | Pixel 110 (13,3) = 4E3227 | Pixel 111 (14,3) = 4E3227 | Pixel 112 (15,3) = 4D3227 | Pixel 113 (16,3) = 7D5845 | Pixel 114 (17,3) = 4E3227 | Pixel 115 (18,3) = 4E3227 | Pixel 116 (19,3) = B1BAC1 | Pixel 117 (20,3) = EBEBF5 | Pixel 118 (21,3) = 16232B | Pixel 119 (22,3) = 16232B | Pixel 120 (23,3) = 15222A | Pixel 121 (24,3) = 15222A | Pixel 122 (25,3) = 15222A | Pixel 123 (26,3) = 101920 | Pixel 124 (27,3) = 15222A | Pixel 125 (28,3) = 101920 | Pixel 126 (29,3) = 15222A | Pixel 127 (30,3) = 101920 | Pixel 128 (31,3) = 15222A
Pixel 129 (0,4) = 15222A | Pixel 130 (1,4) = 15222A | Pixel 131 (2,4) = 16232B | Pixel 132 (3,4) = 15222A | Pixel 133 (4,4) = 16232B | Pixel 134 (5,4) = 18222B | Pixel 135 (6,4) = E9EAEF | Pixel 136 (7,4) = 7D5A47 | Pixel 137 (8,4) = 7B5845 | Pixel 138 (9,4) = 7B5844 | Pixel 139 (10,4) = 503228 | Pixel 140 (11,4) = 4E3226 | Pixel 141 (12,4) = 4E3226 | Pixel 142 (13,4) = 513124 | Pixel 143 (14,4) = 4D3227 | Pixel 144 (15,4) = 513126 | Pixel 145 (16,4) = 503325 | Pixel 146 (17,4) = 503227 | Pixel 147 (18,4) = 4E3227 | Pixel 148 (19,4) = 4E3227 | Pixel 149 (20,4) = 4E332A | Pixel 150 (21,4) = E9ECF3 | Pixel 151 (22,4) = 16232B | Pixel 152 (23,4) = 16232B | Pixel 153 (24,4) = 15222A | Pixel 154 (25,4) = 15222A | Pixel 155 (26,4) = 101920 | Pixel 156 (27,4) = 15222A | Pixel 157 (28,4) = 101920 | Pixel 158 (29,4) = 15222A | Pixel 159 (30,4) = 101920 | Pixel 160 (31,4) = 15222A
Pixel 161 (0,5) = 171A23 | Pixel 162 (1,5) = 171A23 | Pixel 163 (2,5) = 171A23 | Pixel 164 (3,5) = 171A23 | Pixel 165 (4,5) = 181B24 | Pixel 166 (5,5) = E6E9EE | Pixel 167 (6,5) = B5BABE | Pixel 168 (7,5) = 7B5845 | Pixel 169 (8,5) = 7B5844 | Pixel 170 (9,5) = 4F3127 | Pixel 171 (10,5) = 533125 | Pixel 172 (11,5) = 533125 | Pixel 173 (12,5) = 533125 | Pixel 174 (13,5) = C16945 | Pixel 175 (14,5) = C16745 | Pixel 176 (15,5) = C16745 | Pixel 177 (16,5) = C26949 | Pixel 178 (17,5) = 513328 | Pixel 179 (18,5) = 523227 | Pixel 180 (19,5) = 4E3227 | Pixel 181 (20,5) = 4F3528 | Pixel 182 (21,5) = B1BCC2 | Pixel 183 (22,5) = E6E9F0 | Pixel 184 (23,5) = 16232B | Pixel 185 (24,5) = 16232B | Pixel 186 (25,5) = 15222A | Pixel 187 (26,5) = 101920 | Pixel 188 (27,5) = 15222B | Pixel 189 (28,5) = 101920 | Pixel 190 (29,5) = 15222A | Pixel 191 (30,5) = 101920 | Pixel 192 (31,5) = 15222A
Pixel 193 (0,6) = 171A23 | Pixel 194 (1,6) = 171A23 | Pixel 195 (2,6) = 171A23 | Pixel 196 (3,6) = 171A23 | Pixel 197 (4,6) = 181B24 | Pixel 198 (5,6) = E9ECF3 | Pixel 199 (6,6) = 4F3328 | Pixel 200 (7,6) = 7D5A47 | Pixel 201 (8,6) = 4F3127 | Pixel 202 (9,6) = 523120 | Pixel 203 (10,6) = C26947 | Pixel 204 (11,6) = C26845 | Pixel 205 (12,6) = C36947 | Pixel 206 (13,6) = FFB37F | Pixel 207 (14,6) = FFB37F | Pixel 208 (15,6) = FEB080 | Pixel 209 (16,6) = C56B48 | Pixel 210 (17,6) = 533127 | Pixel 211 (18,6) = C26A46 | Pixel 212 (19,6) = 523225 | Pixel 213 (20,6) = 503227 | Pixel 214 (21,6) = 4E3129 | Pixel 215 (22,6) = E8EBF2 | Pixel 216 (23,6) = E9ECF3 | Pixel 217 (24,6) = 202C3C | Pixel 218 (25,6) = 1D2D3A | Pixel 219 (26,6) = 1D2D3A | Pixel 220 (27,6) = 1D2D3A | Pixel 221 (28,6) = 111A21 | Pixel 222 (29,6) = 16232B | Pixel 223 (30,6) = 101920 | Pixel 224 (31,6) = 15222A
Pixel 225 (0,7) = 171A23 | Pixel 226 (1,7) = 171A23 | Pixel 227 (2,7) = 171A23 | Pixel 228 (3,7) = 171A23 | Pixel 229 (4,7) = E7EAF1 | Pixel 230 (5,7) = B4B8C3 | Pixel 231 (6,7) = 4F3327 | Pixel 232 (7,7) = 4E3227 | Pixel 233 (8,7) = 523225 | Pixel 234 (9,7) = C06844 | Pixel 235 (10,7) = ED8D5D | Pixel 236 (11,7) = FEB17D | Pixel 237 (12,7) = FFB37F | Pixel 238 (13,7) = FFB37F | Pixel 239 (14,7) = FEB07F | Pixel 240 (15,7) = FFB37F | Pixel 241 (16,7) = FFB182 | Pixel 242 (17,7) = EB915D | Pixel 243 (18,7) = EB915F | Pixel 244 (19,7) = C46A47 | Pixel 245 (20,7) = 503227 | Pixel 246 (21,7) = 513329 | Pixel 247 (22,7) = AFB8BF | Pixel 248 (23,7) = E7EAF1 | Pixel 249 (24,7) = E9ECF1 | Pixel 250 (25,7) = 8EACB6 | Pixel 251 (26,7) = 8EACB6 | Pixel 252 (27,7) = 8DABB5 | Pixel 253 (28,7) = 1E2E3B | Pixel 254 (29,7) = 16232B | Pixel 255 (30,7) = 101920 | Pixel 256 (31,7) = 15222A
Pixel 257 (0,8) = 171A23 | Pixel 258 (1,8) = 171A23 | Pixel 259 (2,8) = 171A23 | Pixel 260 (3,8) = 181B24 | Pixel 261 (4,8) = E5E9F2 | Pixel 262 (5,8) = 4F3327 | Pixel 263 (6,8) = 4E3227 | Pixel 264 (7,8) = 4E3227 | Pixel 265 (8,8) = 523024 | Pixel 266 (9,8) = EC8E5B | Pixel 267 (10,8) = FEB17D | Pixel 268 (11,8) = FFB37F | Pixel 269 (12,8) = FFB282 | Pixel 270 (13,8) = FFB281 | Pixel 271 (14,8) = FFB281 | Pixel 272 (15,8) = FEB07F | Pixel 273 (16,8) = FEB17D | Pixel 274 (17,8) = EC905D | Pixel 275 (18,8) = EA8E5D | Pixel 276 (19,8) = E78F5F | Pixel 277 (20,8) = 523225 | Pixel 278 (21,8) = 4F3325 | Pixel 279 (22,8) = B0B9C0 | Pixel 280 (23,8) = AFB8BF | Pixel 281 (24,8) = E6E9F0 | Pixel 282 (25,8) = E5EFF1 | Pixel 283 (26,8) = 8EACB6 | Pixel 284 (27,8) = 1E2E3B | Pixel 285 (28,8) = 1E2E3B | Pixel 286 (29,8) = 16232B | Pixel 287 (30,8) = 101920 | Pixel 288 (31,8) = 15222A
Pixel 289 (0,9) = 171A23 | Pixel 290 (1,9) = 171A23 | Pixel 291 (2,9) = 171A23 | Pixel 292 (3,9) = E9ECF1 | Pixel 293 (4,9) = B0B9C0 | Pixel 294 (5,9) = B1B8C0 | Pixel 295 (6,9) = 4E3227 | Pixel 296 (7,9) = 4F3528 | Pixel 297 (8,9) = C06844 | Pixel 298 (9,9) = EB915D | Pixel 299 (10,9) = FFB37F | Pixel 300 (11,9) = FFB37F | Pixel 301 (12,9) = FFB37F | Pixel 302 (13,9) = FFB37F | Pixel 303 (14,9) = FFB37F | Pixel 304 (15,9) = FFB282 | Pixel 305 (16,9) = FEB07F | Pixel 306 (17,9) = FDB384 | Pixel 307 (18,9) = E9915F | Pixel 308 (19,9) = E78F5D | Pixel 309 (20,9) = E9915F | Pixel 310 (21,9) = 4E3425 | Pixel 311 (22,9) = 5F6871 | Pixel 312 (23,9) = 5F6871 | Pixel 313 (24,9) = B0BBC1 | Pixel 314 (25,9) = E9ECF1 | Pixel 315 (26,9) = E6E9F0 | Pixel 316 (27,9) = 1F2F3C | Pixel 317 (28,9) = 1E2E3B | Pixel 318 (29,9) = 293949 | Pixel 319 (30,9) = 101920 | Pixel 320 (31,9) = 15222A
Pixel 321 (0,10) = 171A23 | Pixel 322 (1,10) = 171A23 | Pixel 323 (2,10) = 171A23 | Pixel 324 (3,10) = E6E9F0 | Pixel 325 (4,10) = B0B9C0 | Pixel 326 (5,10) = 212D39 | Pixel 327 (6,10) = 4B3327 | Pixel 328 (7,10) = 523227 | Pixel 329 (8,10) = E98F5D | Pixel 330 (9,10) = EA8E5B | Pixel 331 (10,10) = FFB381 | Pixel 332 (11,10) = FFB382 | Pixel 333 (12,10) = FFB281 | Pixel 334 (13,10) = FEB17D | Pixel 335 (14,10) = FFB37F | Pixel 336 (15,10) = FFB281 | Pixel 337 (16,10) = FBB182 | Pixel 338 (17,10) = 523024 | Pixel 339 (18,10) = 533125 | Pixel 340 (19,10) = 523120 | Pixel 341 (20,10) = E68E60 | Pixel 342 (21,10) = 523225 | Pixel 343 (22,10) = 5E6871 | Pixel 344 (23,10) = 5F6871 | Pixel 345 (24,10) = E6E9F0 | Pixel 346 (25,10) = E6EBF1 | Pixel 347 (26,10) = E7EAF1 | Pixel 348 (27,10) = 1E2E3B | Pixel 349 (28,10) = 1E2E3D | Pixel 350 (29,10) = 283848 | Pixel 351 (30,10) = 101920 | Pixel 352 (31,10) = 15222A
Pixel 353 (0,11) = 171A23 | Pixel 354 (1,11) = 171A23 | Pixel 355 (2,11) = 181B24 | Pixel 356 (3,11) = E7EAF1 | Pixel 357 (4,11) = B0B9C0 | Pixel 358 (5,11) = 1E2E3B | Pixel 359 (6,11) = 1F2C35 | Pixel 360 (7,11) = 503227 | Pixel 361 (8,11) = E98F5D | Pixel 362 (9,11) = E78F5F | Pixel 363 (10,11) = 533223 | Pixel 364 (11,11) = 4F3423 | Pixel 365 (12,11) = 543022 | Pixel 366 (13,11) = FFB281 | Pixel 367 (14,11) = FEB07F | Pixel 368 (15,11) = EC905F | Pixel 369 (16,11) = C36946 | Pixel 370 (17,11) = C46746 | Pixel 371 (18,11) = C06A49 | Pixel 372 (19,11) = C16846 | Pixel 373 (20,11) = EC925E | Pixel 374 (21,11) = C46A47 | Pixel 375 (22,11) = 4E3226 | Pixel 376 (23,11) = 606972 | Pixel 377 (24,11) = E8EDF1 | Pixel 378 (25,11) = 9AD8E7 | Pixel 379 (26,11) = E9ECF3 | Pixel 380 (27,11) = 1F2F3C | Pixel 381 (28,11) = 1E2E3B | Pixel 382 (29,11) = 283949 | Pixel 383 (30,11) = 0F1A20 | Pixel 384 (31,11) = 15222A
Pixel 385 (0,12) = 171A23 | Pixel 386 (1,12) = 171A23 | Pixel 387 (2,12) = 181B24 | Pixel 388 (3,12) = E8EDF3 | Pixel 389 (4,12) = 1E2E3D | Pixel 390 (5,12) = 1F2F3C | Pixel 391 (6,12) = 606A74 | Pixel 392 (7,12) = 4E3226 | Pixel 393 (8,12) = E69061 | Pixel 394 (9,12) = 542E21 | Pixel 395 (10,12) = EB9061 | Pixel 396 (11,12) = C36B47 | Pixel 397 (12,12) = C36947 | Pixel 398 (13,12) = C56846 | Pixel 399 (14,12) = EA8E5D | Pixel 400 (15,12) = EA9260 | Pixel 401 (16,12) = C26845 | Pixel 402 (17,12) = F2EBE5 | Pixel 403 (18,12) = 301C15 | Pixel 404 (19,12) = F1EAE2 | Pixel 405 (20,12) = C56944 | Pixel 406 (21,12) = EA9260 | Pixel 407 (22,12) = 503227 | Pixel 408 (23,12) = 5F6871 | Pixel 409 (24,12) = E8EDF0 | Pixel 410 (25,12) = 9ED9EB | Pixel 411 (26,12) = E6EDF5 | Pixel 412 (27,12) = 1F2F3E | Pixel 413 (28,12) = 1E2E3B | Pixel 414 (29,12) = 283848 | Pixel 415 (30,12) = 1D2D3A | Pixel 416 (31,12) = 15222B
Pixel 417 (0,13) = 171A23 | Pixel 418 (1,13) = 181A26 | Pixel 419 (2,13) = E9ECF1 | Pixel 420 (3,13) = B0B9C0 | Pixel 421 (4,13) = 1E2E3D | Pixel 422 (5,13) = E7EAF1 | Pixel 423 (6,13) = 5F6972 | Pixel 424 (7,13) = 606A73 | Pixel 425 (8,13) = 533326 | Pixel 426 (9,13) = EA905E | Pixel 427 (10,13) = C66C49 | Pixel 428 (11,13) = 351915 | Pixel 429 (12,13) = F1EDE2 | Pixel 430 (13,13) = C56944 | Pixel 431 (14,13) = EB915F | Pixel 432 (15,13) = FEB080 | Pixel 433 (16,13) = EC9260 | Pixel 434 (17,13) = EC9162 | Pixel 435 (18,13) = E98E5F | Pixel 436 (19,13) = EC9260 | Pixel 437 (20,13) = FFB37F | Pixel 438 (21,13) = FEB07F | Pixel 439 (22,13) = 4F3224 | Pixel 440 (23,13) = 616B6D | Pixel 441 (24,13) = 606972 | Pixel 442 (25,13) = E6EEF1 | Pixel 443 (26,13) = 9BDAE9 | Pixel 444 (27,13) = E6EBF1 | Pixel 445 (28,13) = 1F2F3C | Pixel 446 (29,13) = 293949 | Pixel 447 (30,13) = 1E2E3B | Pixel 448 (31,13) = 15222A
Pixel 449 (0,14) = 171A23 | Pixel 450 (1,14) = 171A23 | Pixel 451 (2,14) = E7EAF1 | Pixel 452 (3,14) = E6E9F0 | Pixel 453 (4,14) = B1BAC1 | Pixel 454 (5,14) = E7EAF1 | Pixel 455 (6,14) = 616A73 | Pixel 456 (7,14) = 5E6872 | Pixel 457 (8,14) = 523225 | Pixel 458 (9,14) = E98F5D | Pixel 459 (10,14) = E98F5D | Pixel 460 (11,14) = EA8F60 | Pixel 461 (12,14) = E98F5D | Pixel 462 (13,14) = ED915E | Pixel 463 (14,14) = ED915E | Pixel 464 (15,14) = FFB37F | Pixel 465 (16,14) = FFB281 | Pixel 466 (17,14) = FFB07D | Pixel 467 (18,14) = FEB17D | Pixel 468 (19,14) = FFB37F | Pixel 469 (20,14) = FFB37F | Pixel 470 (21,14) = FFB37F | Pixel 471 (22,14) = EA9260 | Pixel 472 (23,14) = 4F3224 | Pixel 473 (24,14) = 606972 | Pixel 474 (25,14) = E7ECF2 | Pixel 475 (26,14) = 9BDBE7 | Pixel 476 (27,14) = E7ECF2 | Pixel 477 (28,14) = 1F2F3C | Pixel 478 (29,14) = 293949 | Pixel 479 (30,14) = 1E2E3B | Pixel 480 (31,14) = 15222A
Pixel 481 (0,15) = 161A26 | Pixel 482 (1,15) = 161A26 | Pixel 483 (2,15) = 161A26 | Pixel 484 (3,15) = E6E9F2 | Pixel 485 (4,15) = E9ECF1 | Pixel 486 (5,15) = E8E9EE | Pixel 487 (6,15) = 606972 | Pixel 488 (7,15) = 5F686F | Pixel 489 (8,15) = 513424 | Pixel 490 (9,15) = EB915D | Pixel 491 (10,15) = FFB37F | Pixel 492 (11,15) = FFB281 | Pixel 493 (12,15) = FFB281 | Pixel 494 (13,15) = FFB281 | Pixel 495 (14,15) = EB915D | Pixel 496 (15,15) = FFB37F | Pixel 497 (16,15) = FEB07F | Pixel 498 (17,15) = EC925E | Pixel 499 (18,15) = FEB17D | Pixel 500 (19,15) = FEB17D | Pixel 501 (20,15) = FEB17D | Pixel 502 (21,15) = FFB27F | Pixel 503 (22,15) = EB9361 | Pixel 504 (23,15) = 4F3224 | Pixel 505 (24,15) = 606873 | Pixel 506 (25,15) = E8EBF2 | Pixel 507 (26,15) = E7EAF1 | Pixel 508 (27,15) = B1BAC3 | Pixel 509 (28,15) = 1F2F3C | Pixel 510 (29,15) = 293949 | Pixel 511 (30,15) = 1E2E3B | Pixel 512 (31,15) = 1D2D3A
Pixel 513 (0,16) = 17407E | Pixel 514 (1,16) = 17407E | Pixel 515 (2,16) = 1A4280 | Pixel 516 (3,16) = 122F5B | Pixel 517 (4,16) = E6EDF5 | Pixel 518 (5,16) = A0D9EC | Pixel 519 (6,16) = E6EDF3 | Pixel 520 (7,16) = 606972 | Pixel 521 (8,16) = 616775 | Pixel 522 (9,16) = EA9260 | Pixel 523 (10,16) = FFB37F | Pixel 524 (11,16) = FFB37F | Pixel 525 (12,16) = FFB37F | Pixel 526 (13,16) = FFB37F | Pixel 527 (14,16) = FFB37F | Pixel 528 (15,16) = FFB37F | Pixel 529 (16,16) = FFB282 | Pixel 530 (17,16) = C46843 | Pixel 531 (18,16) = EC905D | Pixel 532 (19,16) = FEB17D | Pixel 533 (20,16) = FDB17D | Pixel 534 (21,16) = EC9260 | Pixel 535 (22,16) = EA9260 | Pixel 536 (23,16) = 503325 | Pixel 537 (24,16) = 606972 | Pixel 538 (25,16) = E9ECF3 | Pixel 539 (26,16) = E7EAF1 | Pixel 540 (27,16) = 161922 | Pixel 541 (28,16) = 171A23 | Pixel 542 (29,16) = 293A4A | Pixel 543 (30,16) = 1D2D3A | Pixel 544 (31,16) = 1D2D3A
Pixel 545 (0,17) = 17407E | Pixel 546 (1,17) = 17407E | Pixel 547 (2,17) = 18407D | Pixel 548 (3,17) = 152D5B | Pixel 549 (4,17) = E9ECF3 | Pixel 550 (5,17) = E6EDF3 | Pixel 551 (6,17) = 9CDAE9 | Pixel 552 (7,17) = 606972 | Pixel 553 (8,17) = 606970 | Pixel 554 (9,17) = 5C4136 | Pixel 555 (10,17) = EC905D | Pixel 556 (11,17) = FEB17D | Pixel 557 (12,17) = FEB17D | Pixel 558 (13,17) = EC905D | Pixel 559 (14,17) = EC905F | Pixel 560 (15,17) = C36742 | Pixel 561 (16,17) = C56944 | Pixel 562 (17,17) = C46843 | Pixel 563 (18,17) = FEB17D | Pixel 564 (19,17) = FEB17D | Pixel 565 (20,17) = EC8E5B | Pixel 566 (21,17) = EC905F | Pixel 567 (22,17) = E9915F | Pixel 568 (23,17) = 503228 | Pixel 569 (24,17) = 606972 | Pixel 570 (25,17) = E7EAF1 | Pixel 571 (26,17) = B3BCC5 | Pixel 572 (27,17) = 181B24 | Pixel 573 (28,17) = 171A23 | Pixel 574 (29,17) = 171A23 | Pixel 575 (30,17) = 1D2D3A | Pixel 576 (31,17) = 1D2D3A
Pixel 577 (0,18) = 122D5C | Pixel 578 (1,18) = 122D5C | Pixel 579 (2,18) = 132E5D | Pixel 580 (3,18) = 122D5C | Pixel 581 (4,18) = 122D5A | Pixel 582 (5,18) = E6EDF3 | Pixel 583 (6,18) = 9CDAE9 | Pixel 584 (7,18) = E7EAF1 | Pixel 585 (8,18) = 606A73 | Pixel 586 (9,18) = 594234 | Pixel 587 (10,18) = EB915D | Pixel 588 (11,18) = EC905D | Pixel 589 (12,18) = EC8E5B | Pixel 590 (13,18) = FEB17D | Pixel 591 (14,18) = FEB17D | Pixel 592 (15,18) = FEB17D | Pixel 593 (16,18) = FFB182 | Pixel 594 (17,18) = FFB282 | Pixel 595 (18,18) = FEB080 | Pixel 596 (19,18) = FEB17D | Pixel 597 (20,18) = EA8E5B | Pixel 598 (21,18) = EA8E5B | Pixel 599 (22,18) = E98F5A | Pixel 600 (23,18) = 4E3224 | Pixel 601 (24,18) = 626B74 | Pixel 602 (25,18) = B1BAC1 | Pixel 603 (26,18) = 171A23 | Pixel 604 (27,18) = 181B24 | Pixel 605 (28,18) = 171A23 | Pixel 606 (29,18) = 171A23 | Pixel 607 (30,18) = 2B3B4B | Pixel 608 (31,18) = 1D2D3A
Pixel 609 (0,19) = 112E5A | Pixel 610 (1,19) = 112D5C | Pixel 611 (2,19) = 122E56 | Pixel 612 (3,19) = 142C5C | Pixel 613 (4,19) = 112D5D | Pixel 614 (5,19) = EDEAF5 | Pixel 615 (6,19) = E9ECF3 | Pixel 616 (7,19) = E6E9F0 | Pixel 617 (8,19) = 606A73 | Pixel 618 (9,19) = 616E74 | Pixel 619 (10,19) = C56646 | Pixel 620 (11,19) = EA8E5B | Pixel 621 (12,19) = EC905F | Pixel 622 (13,19) = EC905F | Pixel 623 (14,19) = FFB281 | Pixel 624 (15,19) = FFB07F | Pixel 625 (16,19) = D15E4C | Pixel 626 (17,19) = D2594E | Pixel 627 (18,19) = F09078 | Pixel 628 (19,19) = C66842 | Pixel 629 (20,19) = EA8E5D | Pixel 630 (21,19) = EA8E5B | Pixel 631 (22,19) = C46A48 | Pixel 632 (23,19) = 371B17 | Pixel 633 (24,19) = 171A23 | Pixel 634 (25,19) = 171A23 | Pixel 635 (26,19) = 171A21 | Pixel 636 (27,19) = 171A23 | Pixel 637 (28,19) = 171A23 | Pixel 638 (29,19) = 171A23 | Pixel 639 (30,19) = 171A23 | Pixel 640 (31,19) = 283848
Pixel 641 (0,20) = 141B2B | Pixel 642 (1,20) = 151B2B | Pixel 643 (2,20) = 1B182B | Pixel 644 (3,20) = 068BD0 | Pixel 645 (4,20) = 078ACE | Pixel 646 (5,20) = 038CD0 | Pixel 647 (6,20) = EBE8F1 | Pixel 648 (7,20) = EAE9F1 | Pixel 649 (8,20) = E9ECF3 | Pixel 650 (9,20) = 606A73 | Pixel 651 (10,20) = 596A71 | Pixel 652 (11,20) = C2653C | Pixel 653 (12,20) = EA8E5B | Pixel 654 (13,20) = EA8E5D | Pixel 655 (14,20) = EC905F | Pixel 656 (15,20) = C66844 | Pixel 657 (16,20) = 69110D | Pixel 658 (17,20) = 6B140B | Pixel 659 (18,20) = D05F4F | Pixel 660 (19,20) = EA8E5D | Pixel 661 (20,20) = E98F5B | Pixel 662 (21,20) = E98E5F | Pixel 663 (22,20) = 391C18 | Pixel 664 (23,20) = 171B27 | Pixel 665 (24,20) = 171A23 | Pixel 666 (25,20) = 181B24 | Pixel 667 (26,20) = 171A21 | Pixel 668 (27,20) = 181B24 | Pixel 669 (28,20) = 171A23 | Pixel 670 (29,20) = 171A23 | Pixel 671 (30,20) = 171A21 | Pixel 672 (31,20) = 171A21
Pixel 673 (0,21) = FFB382 | Pixel 674 (1,21) = FFAF7D | Pixel 675 (2,21) = 088DD2 | Pixel 676 (3,21) = 0989D0 | Pixel 677 (4,21) = 066DB0 | Pixel 678 (5,21) = 066DAF | Pixel 679 (6,21) = 066DB0 | Pixel 680 (7,21) = 036CAE | Pixel 681 (8,21) = ECEDF2 | Pixel 682 (9,21) = 5C6876 | Pixel 683 (10,21) = 054783 | Pixel 684 (11,21) = 004889 | Pixel 685 (12,21) = C86B40 | Pixel 686 (13,21) = E98F5A | Pixel 687 (14,21) = EA8E5B | Pixel 688 (15,21) = EA8E5B | Pixel 689 (16,21) = F18E79 | Pixel 690 (17,21) = F18E79 | Pixel 691 (18,21) = F18D75 | Pixel 692 (19,21) = EA8E5D | Pixel 693 (20,21) = EA8E5D | Pixel 694 (21,21) = C56944 | Pixel 695 (22,21) = C36A42 | Pixel 696 (23,21) = 06457B | Pixel 697 (24,21) = 191925 | Pixel 698 (25,21) = 171926 | Pixel 699 (26,21) = 171A23 | Pixel 700 (27,21) = 171A21 | Pixel 701 (28,21) = 171A21 | Pixel 702 (29,21) = 171A23 | Pixel 703 (30,21) = 171A21 | Pixel 704 (31,21) = 171A21
Pixel 705 (0,22) = FFB27F | Pixel 706 (1,22) = 0790D4 | Pixel 707 (2,22) = 046BAD | Pixel 708 (3,22) = 056AAE | Pixel 709 (4,22) = 056AAE | Pixel 710 (5,22) = 056BAD | Pixel 711 (6,22) = 046BAD | Pixel 712 (7,22) = 014886 | Pixel 713 (8,22) = 036AAC | Pixel 714 (9,22) = 056BAD | Pixel 715 (10,22) = 034786 | Pixel 716 (11,22) = 0368AE | Pixel 717 (12,22) = 01468B | Pixel 718 (13,22) = C56741 | Pixel 719 (14,22) = EA8E5D | Pixel 720 (15,22) = EA8E5D | Pixel 721 (16,22) = C56743 | Pixel 722 (17,22) = C56743 | Pixel 723 (18,22) = C66A45 | Pixel 724 (19,22) = E98F5B | Pixel 725 (20,22) = E98F5B | Pixel 726 (21,22) = C56944 | Pixel 727 (22,22) = C36A42 | Pixel 728 (23,22) = 054582 | Pixel 729 (24,22) = 044481 | Pixel 730 (25,22) = 08437D | Pixel 731 (26,22) = 161A26 | Pixel 732 (27,22) = 161A26 | Pixel 733 (28,22) = 171A23 | Pixel 734 (29,22) = 171A23 | Pixel 735 (30,22) = 171A23 | Pixel 736 (31,22) = 171A23
Pixel 737 (0,23) = FFB27F | Pixel 738 (1,23) = 046BAE | Pixel 739 (2,23) = 076DAF | Pixel 740 (3,23) = 014785 | Pixel 741 (4,23) = 024886 | Pixel 742 (5,23) = 046AAC | Pixel 743 (6,23) = 046BAE | Pixel 744 (7,23) = 024886 | Pixel 745 (8,23) = 046AAC | Pixel 746 (9,23) = 046AAC | Pixel 747 (10,23) = 024886 | Pixel 748 (11,23) = 046AAC | Pixel 749 (12,23) = 014582 | Pixel 750 (13,23) = EB905B | Pixel 751 (14,23) = C56942 | Pixel 752 (15,23) = E88E59 | Pixel 753 (16,23) = E98D5A | Pixel 754 (17,23) = E98D5A | Pixel 755 (18,23) = E98E59 | Pixel 756 (19,23) = E98E59 | Pixel 757 (20,23) = C46843 | Pixel 758 (21,23) = EA8F5A | Pixel 759 (22,23) = CA693C | Pixel 760 (23,23) = 004682 | Pixel 761 (24,23) = 014782 | Pixel 762 (25,23) = 076AAB | Pixel 763 (26,23) = 01467F | Pixel 764 (27,23) = 04457F | Pixel 765 (28,23) = 161A26 | Pixel 766 (29,23) = 1A1826 | Pixel 767 (30,23) = 171A23 | Pixel 768 (31,23) = 171A23
Pixel 769 (0,24) = EE905D | Pixel 770 (1,24) = 024886 | Pixel 771 (2,24) = 014785 | Pixel 772 (3,24) = 014785 | Pixel 773 (4,24) = 014785 | Pixel 774 (5,24) = 0568AB | Pixel 775 (6,24) = 014785 | Pixel 776 (7,24) = 034786 | Pixel 777 (8,24) = 046AAC | Pixel 778 (9,24) = 046AAA | Pixel 779 (10,24) = 014785 | Pixel 780 (11,24) = 0669AA | Pixel 781 (12,24) = 0668A9 | Pixel 782 (13,24) = 024687 | Pixel 783 (14,24) = E98B55 | Pixel 784 (15,24) = C56944 | Pixel 785 (16,24) = C46745 | Pixel 786 (17,24) = C46843 | Pixel 787 (18,24) = C46843 | Pixel 788 (19,24) = C46841 | Pixel 789 (20,24) = F0905E | Pixel 790 (21,24) = CA6B3F | Pixel 791 (22,24) = 014785 | Pixel 792 (23,24) = 014681 | Pixel 793 (24,24) = 024782 | Pixel 794 (25,24) = 024685 | Pixel 795 (26,24) = 0469AD | Pixel 796 (27,24) = 0667AB | Pixel 797 (28,24) = 034581 | Pixel 798 (29,24) = 054781 | Pixel 799 (30,24) = 191826 | Pixel 800 (31,24) = 161A25
Pixel 801 (0,25) = EA8E5D | Pixel 802 (1,25) = 044683 | Pixel 803 (2,25) = 034581 | Pixel 804 (3,25) = 034484 | Pixel 805 (4,25) = 034582 | Pixel 806 (5,25) = 026CAA | Pixel 807 (6,25) = 01467F | Pixel 808 (7,25) = 0469B1 | Pixel 809 (8,25) = 026BAD | Pixel 810 (9,25) = 026AA7 | Pixel 811 (10,25) = 016AAC | Pixel 812 (11,25) = 016AAB | Pixel 813 (12,25) = 016BA9 | Pixel 814 (13,25) = 016AAE | Pixel 815 (14,25) = 024886 | Pixel 816 (15,25) = ED8D5B | Pixel 817 (16,25) = E78F5D | Pixel 818 (17,25) = E98C60 | Pixel 819 (18,25) = EC905D | Pixel 820 (19,25) = EA8F60 | Pixel 821 (20,25) = 044682 | Pixel 822 (21,25) = 034581 | Pixel 823 (22,25) = 054680 | Pixel 824 (23,25) = 03457F | Pixel 825 (24,25) = 01467F | Pixel 826 (25,25) = 03457F | Pixel 827 (26,25) = 044680 | Pixel 828 (27,25) = 03457F | Pixel 829 (28,25) = 0268B0 | Pixel 830 (29,25) = 0168AD | Pixel 831 (30,25) = 024782 | Pixel 832 (31,25) = 06447F
Pixel 833 (0,26) = 020001 | Pixel 834 (1,26) = 010100 | Pixel 835 (2,26) = 000300 | Pixel 836 (3,26) = 000201 | Pixel 837 (4,26) = 000200 | Pixel 838 (5,26) = 010103 | Pixel 839 (6,26) = 010100 | Pixel 840 (7,26) = 010103 | Pixel 841 (8,26) = 010103 | Pixel 842 (9,26) = 000200 | Pixel 843 (10,26) = 010101 | Pixel 844 (11,26) = 000300 | Pixel 845 (12,26) = 000300 | Pixel 846 (13,26) = 000300 | Pixel 847 (14,26) = 000300 | Pixel 848 (15,26) = 020001 | Pixel 849 (16,26) = 000200 | Pixel 850 (17,26) = 000300 | Pixel 851 (18,26) = 000300 | Pixel 852 (19,26) = 000300 | Pixel 853 (20,26) = 000200 | Pixel 854 (21,26) = 020003 | Pixel 855 (22,26) = 000200 | Pixel 856 (23,26) = 000300 | Pixel 857 (24,26) = 000300 | Pixel 858 (25,26) = 000300 | Pixel 859 (26,26) = 020003 | Pixel 860 (27,26) = 010100 | Pixel 861 (28,26) = 010103 | Pixel 862 (29,26) = 010103 | Pixel 863 (30,26) = 000200 | Pixel 864 (31,26) = 020003
Pixel 865 (0,27) = 000200 | Pixel 866 (1,27) = F9181E | Pixel 867 (2,27) = FA1921 | Pixel 868 (3,27) = FB181F | Pixel 869 (4,27) = FD1C24 | Pixel 870 (5,27) = 000200 | Pixel 871 (6,27) = FE1824 | Pixel 872 (7,27) = 000201 | Pixel 873 (8,27) = 000200 | Pixel 874 (9,27) = FE1B26 | Pixel 875 (10,27) = 000300 | Pixel 876 (11,27) = FB1A1E | Pixel 877 (12,27) = FB181F | Pixel 878 (13,27) = FB181F | Pixel 879 (14,27) = FE1B24 | Pixel 880 (15,27) = 000300 | Pixel 881 (16,27) = FB191D | Pixel 882 (17,27) = FA1A1B | Pixel 883 (18,27) = FA181C | Pixel 884 (19,27) = FE1824 | Pixel 885 (20,27) = FC1922 | Pixel 886 (21,27) = 000200 | Pixel 887 (22,27) = FD181F | Pixel 888 (23,27) = FD181D | Pixel 889 (24,27) = F91921 | Pixel 890 (25,27) = FC1924 | Pixel 891 (26,27) = 000200 | Pixel 892 (27,27) = FF1A28 | Pixel 893 (28,27) = 000200 | Pixel 894 (29,27) = 000200 | Pixel 895 (30,27) = FF1724 | Pixel 896 (31,27) = 000201
Pixel 897 (0,28) = 000200 | Pixel 898 (1,28) = FE1822 | Pixel 899 (2,28) = B8292B | Pixel 900 (3,28) = BC2B30 | Pixel 901 (4,28) = 000201 | Pixel 902 (5,28) = 000200 | Pixel 903 (6,28) = FA1921 | Pixel 904 (7,28) = BD282A | Pixel 905 (8,28) = BD2B2C | Pixel 906 (9,28) = FB1823 | Pixel 907 (10,28) = 000200 | Pixel 908 (11,28) = FB1A20 | Pixel 909 (12,28) = BD2729 | Pixel 910 (13,28) = BD262B | Pixel 911 (14,28) = 000200 | Pixel 912 (15,28) = 000200 | Pixel 913 (16,28) = FB191D | Pixel 914 (17,28) = FE1824 | Pixel 915 (18,28) = 000300 | Pixel 916 (19,28) = 000400 | Pixel 917 (20,28) = FF1825 | Pixel 918 (21,28) = 000200 | Pixel 919 (22,28) = FB1A20 | Pixel 920 (23,28) = BD282C | Pixel 921 (24,28) = C22830 | Pixel 922 (25,28) = 000201 | Pixel 923 (26,28) = 010101 | Pixel 924 (27,28) = 000200 | Pixel 925 (28,28) = FB1A20 | Pixel 926 (29,28) = FA1A24 | Pixel 927 (30,28) = 000201 | Pixel 928 (31,28) = 010101
Pixel 929 (0,29) = 010101 | Pixel 930 (1,29) = 000301 | Pixel 931 (2,29) = 000400 | Pixel 932 (3,29) = 000300 | Pixel 933 (4,29) = FE181B | Pixel 934 (5,29) = 000400 | Pixel 935 (6,29) = FC1924 | Pixel 936 (7,29) = 430000 | Pixel 937 (8,29) = 430000 | Pixel 938 (9,29) = FB1823 | Pixel 939 (10,29) = 000300 | Pixel 940 (11,29) = FB1821 | Pixel 941 (12,29) = 490000 | Pixel 942 (13,29) = 490000 | Pixel 943 (14,29) = 000200 | Pixel 944 (15,29) = 000200 | Pixel 945 (16,29) = FA191D | Pixel 946 (17,29) = FB191D | Pixel 947 (18,29) = FD181F | Pixel 948 (19,29) = FB1924 | Pixel 949 (20,29) = 000301 | Pixel 950 (21,29) = 000200 | Pixel 951 (22,29) = FA181A | Pixel 952 (23,29) = 4A0000 | Pixel 953 (24,29) = 4B0000 | Pixel 954 (25,29) = 000300 | Pixel 955 (26,29) = 010101 | Pixel 956 (27,29) = 000200 | Pixel 957 (28,29) = F81B20 | Pixel 958 (29,29) = FA171E | Pixel 959 (30,29) = 000200 | Pixel 960 (31,29) = 010101
Pixel 961 (0,30) = 000200 | Pixel 962 (1,30) = FC1920 | Pixel 963 (2,30) = FD181F | Pixel 964 (3,30) = F81B20 | Pixel 965 (4,30) = FB181F | Pixel 966 (5,30) = 000400 | Pixel 967 (6,30) = FF1724 | Pixel 968 (7,30) = 000201 | Pixel 969 (8,30) = 000300 | Pixel 970 (9,30) = FA1623 | Pixel 971 (10,30) = 000200 | Pixel 972 (11,30) = FD161E | Pixel 973 (12,30) = FA191F | Pixel 974 (13,30) = F71A1F | Pixel 975 (14,30) = FD1721 | Pixel 976 (15,30) = 000200 | Pixel 977 (16,30) = FC1A1C | Pixel 978 (17,30) = FF1724 | Pixel 979 (18,30) = 000400 | Pixel 980 (19,30) = FB1A22 | Pixel 981 (20,30) = FC1924 | Pixel 982 (21,30) = 000200 | Pixel 983 (22,30) = FB1A20 | Pixel 984 (23,30) = FB181F | Pixel 985 (24,30) = F9181E | Pixel 986 (25,30) = FF1822 | Pixel 987 (26,30) = 000300 | Pixel 988 (27,30) = FE1624 | Pixel 989 (28,30) = 000200 | Pixel 990 (29,30) = 000200 | Pixel 991 (30,30) = FD1A25 | Pixel 992 (31,30) = 000201
Pixel 993 (0,31) = 010101 | Pixel 994 (1,31) = 000201 | Pixel 995 (2,31) = 000201 | Pixel 996 (3,31) = 000201 | Pixel 997 (4,31) = 010101 | Pixel 998 (5,31) = 010101 | Pixel 999 (6,31) = 000201 | Pixel 1000 (7,31) = 010101 | Pixel 1001 (8,31) = 010101 | Pixel 1002 (9,31) = 000201 | Pixel 1003 (10,31) = 010101 | Pixel 1004 (11,31) = 000201 | Pixel 1005 (12,31) = 000201 | Pixel 1006 (13,31) = 000201 | Pixel 1007 (14,31) = 000201 | Pixel 1008 (15,31) = 010101 | Pixel 1009 (16,31) = 000201 | Pixel 1010 (17,31) = 010101 | Pixel 1011 (18,31) = 010101 | Pixel 1012 (19,31) = 000201 | Pixel 1013 (20,31) = 010101 | Pixel 1014 (21,31) = 010101 | Pixel 1015 (22,31) = 000201 | Pixel 1016 (23,31) = 000201 | Pixel 1017 (24,31) = 000201 | Pixel 1018 (25,31) = 010101 | Pixel 1019 (26,31) = 010101 | Pixel 1020 (27,31) = 000201 | Pixel 1021 (28,31) = 010101 | Pixel 1022 (29,31) = 010101 | Pixel 1023 (30,31) = 000201 | Pixel 1024 (31,31) = 010101
        ]]
    },
    {
        name = "Narutokoss",
        playlist = "Memes",
        map = [[
Pixel 1 (0,0) = 502F01 | Pixel 2 (1,0) = FEE704 | Pixel 3 (2,0) = FCE504 | Pixel 4 (3,0) = FDE805 | Pixel 5 (4,0) = FDE605 | Pixel 6 (5,0) = EFAB01 | Pixel 7 (6,0) = 000000 | Pixel 8 (7,0) = 013B9F | Pixel 9 (8,0) = 003A9F | Pixel 10 (9,0) = 000002 | Pixel 11 (10,0) = 003EA8 | Pixel 12 (11,0) = 003BA1 | Pixel 13 (12,0) = 022164 | Pixel 14 (13,0) = 022062 | Pixel 15 (14,0) = 000002 | Pixel 16 (15,0) = 000000 | Pixel 17 (16,0) = FCE102 | Pixel 18 (17,0) = FDE605 | Pixel 19 (18,0) = FCE404 | Pixel 20 (19,0) = FCE503 | Pixel 21 (20,0) = 000000 | Pixel 22 (21,0) = 202647 | Pixel 23 (22,0) = 212749 | Pixel 24 (23,0) = 04040A | Pixel 25 (24,0) = 040309 | Pixel 26 (25,0) = 1F2546 | Pixel 27 (26,0) = 1F2546 | Pixel 28 (27,0) = 1F2545 | Pixel 29 (28,0) = 202647 | Pixel 30 (29,0) = 202647 | Pixel 31 (30,0) = 212748 | Pixel 32 (31,0) = 030307
Pixel 33 (0,1) = ECAA02 | Pixel 34 (1,1) = F8DD06 | Pixel 35 (2,1) = FAE207 | Pixel 36 (3,1) = FAE209 | Pixel 37 (4,1) = F9E107 | Pixel 38 (5,1) = 040404 | Pixel 39 (6,1) = 000002 | Pixel 40 (7,1) = 021745 | Pixel 41 (8,1) = 01399F | Pixel 42 (9,1) = 013DA4 | Pixel 43 (10,1) = 013DA4 | Pixel 44 (11,1) = 013DA3 | Pixel 45 (12,1) = 010105 | Pixel 46 (13,1) = 000002 | Pixel 47 (14,1) = BCBACD | Pixel 48 (15,1) = 020202 | Pixel 49 (16,1) = 000000 | Pixel 50 (17,1) = F8E006 | Pixel 51 (18,1) = F9E007 | Pixel 52 (19,1) = F9E006 | Pixel 53 (20,1) = 151A2E | Pixel 54 (21,1) = 202544 | Pixel 55 (22,1) = 1F2443 | Pixel 56 (23,1) = 040409 | Pixel 57 (24,1) = 202545 | Pixel 58 (25,1) = 202545 | Pixel 59 (26,1) = 202545 | Pixel 60 (27,1) = 202544 | Pixel 61 (28,1) = 202544 | Pixel 62 (29,1) = 202544 | Pixel 63 (30,1) = 020207 | Pixel 64 (31,1) = 1E2341
Pixel 65 (0,2) = EEAA03 | Pixel 66 (1,2) = EAA502 | Pixel 67 (2,2) = E9A301 | Pixel 68 (3,2) = F9E108 | Pixel 69 (4,2) = 000200 | Pixel 70 (5,2) = 002360 | Pixel 71 (6,2) = 013CA1 | Pixel 72 (7,2) = 013CA5 | Pixel 73 (8,2) = 013EA8 | Pixel 74 (9,2) = 013DA5 | Pixel 75 (10,2) = 013DA4 | Pixel 76 (11,2) = 003CA5 | Pixel 77 (12,2) = 010101 | Pixel 78 (13,2) = BDBACD | Pixel 79 (14,2) = 4F4E62 | Pixel 80 (15,2) = C1BFD1 | Pixel 81 (16,2) = F2F1F5 | Pixel 82 (17,2) = 020202 | Pixel 83 (18,2) = 000000 | Pixel 84 (19,2) = 000000 | Pixel 85 (20,2) = 1F2443 | Pixel 86 (21,2) = 1F2343 | Pixel 87 (22,2) = 1F2341 | Pixel 88 (23,2) = 202445 | Pixel 89 (24,2) = 202544 | Pixel 90 (25,2) = 202545 | Pixel 91 (26,2) = 090810 | Pixel 92 (27,2) = 202543 | Pixel 93 (28,2) = 202544 | Pixel 94 (29,2) = 1F2443 | Pixel 95 (30,2) = 1F2441 | Pixel 96 (31,2) = 1E2340
Pixel 97 (0,3) = EFAB03 | Pixel 98 (1,3) = E9A203 | Pixel 99 (2,3) = 010101 | Pixel 100 (3,3) = 302300 | Pixel 101 (4,3) = 000100 | Pixel 102 (5,3) = 02184B | Pixel 103 (6,3) = 003BA5 | Pixel 104 (7,3) = 013EA7 | Pixel 105 (8,3) = 013FA4 | Pixel 106 (9,3) = 013CA5 | Pixel 107 (10,3) = 013DA5 | Pixel 108 (11,3) = 003AA4 | Pixel 109 (12,3) = 9491A8 | Pixel 110 (13,3) = BEBCCE | Pixel 111 (14,3) = C0BED0 | Pixel 112 (15,3) = C0BED0 | Pixel 113 (16,3) = BFBDD0 | Pixel 114 (17,3) = F1F1F5 | Pixel 115 (18,3) = B8B4C7 | Pixel 116 (19,3) = 010104 | Pixel 117 (20,3) = 202443 | Pixel 118 (21,3) = 212543 | Pixel 119 (22,3) = 030308 | Pixel 120 (23,3) = 202544 | Pixel 121 (24,3) = 202443 | Pixel 122 (25,3) = 090811 | Pixel 123 (26,3) = 090811 | Pixel 124 (27,3) = 202543 | Pixel 125 (28,3) = 1F2442 | Pixel 126 (29,3) = 030308 | Pixel 127 (30,3) = 1F2442 | Pixel 128 (31,3) = 202542
Pixel 129 (0,4) = 000000 | Pixel 130 (1,4) = 000000 | Pixel 131 (2,4) = F9E008 | Pixel 132 (3,4) = 000000 | Pixel 133 (4,4) = 0C0901 | Pixel 134 (5,4) = 020202 | Pixel 135 (6,4) = 000003 | Pixel 136 (7,4) = 003CAA | Pixel 137 (8,4) = 013CA5 | Pixel 138 (9,4) = 01133E | Pixel 139 (10,4) = 013DA4 | Pixel 140 (11,4) = 000004 | Pixel 141 (12,4) = 8F8CA0 | Pixel 142 (13,4) = 7F7D8E | Pixel 143 (14,4) = C1BFD0 | Pixel 144 (15,4) = BFBDD0 | Pixel 145 (16,4) = C0BED1 | Pixel 146 (17,4) = F1F0F6 | Pixel 147 (18,4) = 0D0B10 | Pixel 148 (19,4) = 1D2241 | Pixel 149 (20,4) = 1F2443 | Pixel 150 (21,4) = 030308 | Pixel 151 (22,4) = 1F2342 | Pixel 152 (23,4) = 212545 | Pixel 153 (24,4) = 090811 | Pixel 154 (25,4) = 090811 | Pixel 155 (26,4) = 202445 | Pixel 156 (27,4) = 1F2544 | Pixel 157 (28,4) = 202545 | Pixel 158 (29,4) = 202545 | Pixel 159 (30,4) = 1F2443 | Pixel 160 (31,4) = 1F2441
Pixel 161 (0,5) = C37A09 | Pixel 162 (1,5) = FAE207 | Pixel 163 (2,5) = F9E109 | Pixel 164 (3,5) = F9E208 | Pixel 165 (4,5) = 020202 | Pixel 166 (5,5) = F9E008 | Pixel 167 (6,5) = 090B00 | Pixel 168 (7,5) = 010101 | Pixel 169 (8,5) = 000009 | Pixel 170 (9,5) = 0039A6 | Pixel 171 (10,5) = 01399D | Pixel 172 (11,5) = 000004 | Pixel 173 (12,5) = 514F61 | Pixel 174 (13,5) = BFBCCF | Pixel 175 (14,5) = BFBDD0 | Pixel 176 (15,5) = BFBDD0 | Pixel 177 (16,5) = F1F1F6 | Pixel 178 (17,5) = F0F0F5 | Pixel 179 (18,5) = 010105 | Pixel 180 (19,5) = 202543 | Pixel 181 (20,5) = 15182D | Pixel 182 (21,5) = 1F2344 | Pixel 183 (22,5) = 1E2242 | Pixel 184 (23,5) = 090911 | Pixel 185 (24,5) = 0A0911 | Pixel 186 (25,5) = 0A0911 | Pixel 187 (26,5) = 202444 | Pixel 188 (27,5) = 1F2442 | Pixel 189 (28,5) = 040409 | Pixel 190 (29,5) = 1F2342 | Pixel 191 (30,5) = 090911 | Pixel 192 (31,5) = 1E223F
Pixel 193 (0,6) = F4B861 | Pixel 194 (1,6) = CA8104 | Pixel 195 (2,6) = FAE208 | Pixel 196 (3,6) = FAE108 | Pixel 197 (4,6) = F9E108 | Pixel 198 (5,6) = FAE008 | Pixel 199 (6,6) = FAE009 | Pixel 200 (7,6) = EBAD05 | Pixel 201 (8,6) = EEB005 | Pixel 202 (9,6) = 000000 | Pixel 203 (10,6) = 000001 | Pixel 204 (11,6) = 010106 | Pixel 205 (12,6) = 878499 | Pixel 206 (13,6) = BFBDD0 | Pixel 207 (14,6) = BFBDD0 | Pixel 208 (15,6) = BFBDD0 | Pixel 209 (16,6) = F1F0F5 | Pixel 210 (17,6) = 010104 | Pixel 211 (18,6) = 1F2240 | Pixel 212 (19,6) = 1F2442 | Pixel 213 (20,6) = 040308 | Pixel 214 (21,6) = 1F2142 | Pixel 215 (22,6) = 080810 | Pixel 216 (23,6) = 0A0911 | Pixel 217 (24,6) = 010101 | Pixel 218 (25,6) = 090911 | Pixel 219 (26,6) = 1F2344 | Pixel 220 (27,6) = 080A13 | Pixel 221 (28,6) = 1F2442 | Pixel 222 (29,6) = 1F2443 | Pixel 223 (30,6) = 090911 | Pixel 224 (31,6) = 0A0911
Pixel 225 (0,7) = F2CE3F | Pixel 226 (1,7) = 763608 | Pixel 227 (2,7) = F9E108 | Pixel 228 (3,7) = F9E108 | Pixel 229 (4,7) = F9DE05 | Pixel 230 (5,7) = 030000 | Pixel 231 (6,7) = F8DE07 | Pixel 232 (7,7) = 030001 | Pixel 233 (8,7) = F4C912 | Pixel 234 (9,7) = 724E3A | Pixel 235 (10,7) = F8A732 | Pixel 236 (11,7) = 040402 | Pixel 237 (12,7) = 000001 | Pixel 238 (13,7) = BCBACD | Pixel 239 (14,7) = C0BED1 | Pixel 240 (15,7) = BDBBCF | Pixel 241 (16,7) = F0F0F5 | Pixel 242 (17,7) = 000000 | Pixel 243 (18,7) = 1F2343 | Pixel 244 (19,7) = 1F2442 | Pixel 245 (20,7) = 0A0B16 | Pixel 246 (21,7) = 1F2141 | Pixel 247 (22,7) = 0A0911 | Pixel 248 (23,7) = 030205 | Pixel 249 (24,7) = 9B97AE | Pixel 250 (25,7) = EDEDF4 | Pixel 251 (26,7) = 1E2141 | Pixel 252 (27,7) = 030308 | Pixel 253 (28,7) = 202443 | Pixel 254 (29,7) = 202544 | Pixel 255 (30,7) = 0A0912 | Pixel 256 (31,7) = 0A0910
Pixel 257 (0,8) = F38769 | Pixel 258 (1,8) = 7E3A0D | Pixel 259 (2,8) = F9E007 | Pixel 260 (3,8) = 020700 | Pixel 261 (4,8) = FCA987 | Pixel 262 (5,8) = 050001 | Pixel 263 (6,8) = F2D501 | Pixel 264 (7,8) = FDAD88 | Pixel 265 (8,8) = FBB46D | Pixel 266 (9,8) = FDAE88 | Pixel 267 (10,8) = 1A0506 | Pixel 268 (11,8) = FDAB86 | Pixel 269 (12,8) = 85372B | Pixel 270 (13,8) = 000000 | Pixel 271 (14,8) = 000003 | Pixel 272 (15,8) = 8B89A0 | Pixel 273 (16,8) = BCBACE | Pixel 274 (17,8) = 202344 | Pixel 275 (18,8) = 202545 | Pixel 276 (19,8) = 040309 | Pixel 277 (20,8) = 1F2242 | Pixel 278 (21,8) = 0A0911 | Pixel 279 (22,8) = 040306 | Pixel 280 (23,8) = 333242 | Pixel 281 (24,8) = 343345 | Pixel 282 (25,8) = BDBBCE | Pixel 283 (26,8) = 07070E | Pixel 284 (27,8) = 070710 | Pixel 285 (28,8) = 202544 | Pixel 286 (29,8) = 0A0912 | Pixel 287 (30,8) = 0A0912 | Pixel 288 (31,8) = 0A0911
Pixel 289 (0,9) = ED8265 | Pixel 290 (1,9) = F28064 | Pixel 291 (2,9) = 060000 | Pixel 292 (3,9) = DE9A7B | Pixel 293 (4,9) = FEAF8B | Pixel 294 (5,9) = 030001 | Pixel 295 (6,9) = 060200 | Pixel 296 (7,9) = FDAF8C | Pixel 297 (8,9) = FDAB85 | Pixel 298 (9,9) = 65241F | Pixel 299 (10,9) = FDAD89 | Pixel 300 (11,9) = FEB18B | Pixel 301 (12,9) = FDAE8A | Pixel 302 (13,9) = FCAB86 | Pixel 303 (14,9) = C66851 | Pixel 304 (15,9) = 9C6216 | Pixel 305 (16,9) = 01020A | Pixel 306 (17,9) = 202345 | Pixel 307 (18,9) = 202345 | Pixel 308 (19,9) = 04040A | Pixel 309 (20,9) = 1D2041 | Pixel 310 (21,9) = 050408 | Pixel 311 (22,9) = 9D99AE | Pixel 312 (23,9) = 292836 | Pixel 313 (24,9) = F0EFF5 | Pixel 314 (25,9) = 020104 | Pixel 315 (26,9) = 08070E | Pixel 316 (27,9) = 202443 | Pixel 317 (28,9) = 202443 | Pixel 318 (29,9) = 0A0911 | Pixel 319 (30,9) = 0A0914 | Pixel 320 (31,9) = 0A0911
Pixel 321 (0,10) = E8785C | Pixel 322 (1,10) = FEAE8D | Pixel 323 (2,10) = FDAE8A | Pixel 324 (3,10) = FDAF8B | Pixel 325 (4,10) = FEB08C | Pixel 326 (5,10) = 020000 | Pixel 327 (6,10) = FEAF8B | Pixel 328 (7,10) = FEAF8B | Pixel 329 (8,10) = FEAF8A | Pixel 330 (9,10) = FDAB86 | Pixel 331 (10,10) = 4B2B20 | Pixel 332 (11,10) = 020001 | Pixel 333 (12,10) = C3BECF | Pixel 334 (13,10) = C5C0D0 | Pixel 335 (14,10) = FDAC88 | Pixel 336 (15,10) = EFAB19 | Pixel 337 (16,10) = 010000 | Pixel 338 (17,10) = 010205 | Pixel 339 (18,10) = 040409 | Pixel 340 (19,10) = 1F2143 | Pixel 341 (20,10) = 090710 | Pixel 342 (21,10) = 3D3D47 | Pixel 343 (22,10) = A09DB3 | Pixel 344 (23,10) = 464552 | Pixel 345 (24,10) = F0EFF5 | Pixel 346 (25,10) = 020104 | Pixel 347 (26,10) = 08080F | Pixel 348 (27,10) = 202344 | Pixel 349 (28,10) = 202445 | Pixel 350 (29,10) = 090811 | Pixel 351 (30,10) = 0A0913 | Pixel 352 (31,10) = 0B0A11
Pixel 353 (0,11) = A94C3B | Pixel 354 (1,11) = FEB38F | Pixel 355 (2,11) = FEB08D | Pixel 356 (3,11) = FCAF8B | Pixel 357 (4,11) = FEAF8C | Pixel 358 (5,11) = FDAF8B | Pixel 359 (6,11) = FEAF8C | Pixel 360 (7,11) = FDAE8A | Pixel 361 (8,11) = FEAE8B | Pixel 362 (9,11) = 010100 | Pixel 363 (10,11) = FAFAFD | Pixel 364 (11,11) = FAFAFC | Pixel 365 (12,11) = FAFAFC | Pixel 366 (13,11) = FCFCFD | Pixel 367 (14,11) = 040002 | Pixel 368 (15,11) = 030000 | Pixel 369 (16,11) = 040000 | Pixel 370 (17,11) = 000000 | Pixel 371 (18,11) = 0A0912 | Pixel 372 (19,11) = 202447 | Pixel 373 (20,11) = 070708 | Pixel 374 (21,11) = 3E3D4B | Pixel 375 (22,11) = 292634 | Pixel 376 (23,11) = A5A2B4 | Pixel 377 (24,11) = C1BFD1 | Pixel 378 (25,11) = 020205 | Pixel 379 (26,11) = 090810 | Pixel 380 (27,11) = 0B0B17 | Pixel 381 (28,11) = 0A0912 | Pixel 382 (29,11) = 1F2344 | Pixel 383 (30,11) = 090912 | Pixel 384 (31,11) = 0A0910
Pixel 385 (0,12) = F3B089 | Pixel 386 (1,12) = FDAE8A | Pixel 387 (2,12) = FDAA89 | Pixel 388 (3,12) = 5D201A | Pixel 389 (4,12) = FDB08C | Pixel 390 (5,12) = FDAF8C | Pixel 391 (6,12) = FDAF8B | Pixel 392 (7,12) = FDAF8B | Pixel 393 (8,12) = FDAF8A | Pixel 394 (9,12) = B7B2C3 | Pixel 395 (10,12) = FAFAFC | Pixel 396 (11,12) = FBFAFC | Pixel 397 (12,12) = FBFAFC | Pixel 398 (13,12) = FAFAFC | Pixel 399 (14,12) = 030001 | Pixel 400 (15,12) = FCA884 | Pixel 401 (16,12) = A64F36 | Pixel 402 (17,12) = 020001 | Pixel 403 (18,12) = 16172D | Pixel 404 (19,12) = 202146 | Pixel 405 (20,12) = BEBBCB | Pixel 406 (21,12) = BBB8CB | Pixel 407 (22,12) = C0BECF | Pixel 408 (23,12) = F1F0F5 | Pixel 409 (24,12) = BDBACE | Pixel 410 (25,12) = 090810 | Pixel 411 (26,12) = 202244 | Pixel 412 (27,12) = 0D0D1A | Pixel 413 (28,12) = 0B0913 | Pixel 414 (29,12) = 202243 | Pixel 415 (30,12) = 0A0912 | Pixel 416 (31,12) = 0A0911
Pixel 417 (0,13) = 672821 | Pixel 418 (1,13) = FDAD89 | Pixel 419 (2,13) = FEB08C | Pixel 420 (3,13) = FDAF8B | Pixel 421 (4,13) = FDAF8B | Pixel 422 (5,13) = FDAE8B | Pixel 423 (6,13) = FEB08C | Pixel 424 (7,13) = FDAF8B | Pixel 425 (8,13) = 83382D | Pixel 426 (9,13) = FAFAFC | Pixel 427 (10,13) = FAFAFC | Pixel 428 (11,13) = FBFAFC | Pixel 429 (12,13) = FAFAFD | Pixel 430 (13,13) = 000000 | Pixel 431 (14,13) = 080100 | Pixel 432 (15,13) = F89779 | Pixel 433 (16,13) = FDAA87 | Pixel 434 (17,13) = 090811 | Pixel 435 (18,13) = 1C1E3B | Pixel 436 (19,13) = 06050A | Pixel 437 (20,13) = EBA091 | Pixel 438 (21,13) = 492D26 | Pixel 439 (22,13) = 020206 | Pixel 440 (23,13) = 6C6B7D | Pixel 441 (24,13) = 9291A1 | Pixel 442 (25,13) = 090810 | Pixel 443 (26,13) = 202243 | Pixel 444 (27,13) = 0A0912 | Pixel 445 (28,13) = 0A0912 | Pixel 446 (29,13) = 202143 | Pixel 447 (30,13) = 0A0911 | Pixel 448 (31,13) = 0B0911
Pixel 449 (0,14) = F3B18C | Pixel 450 (1,14) = FDAD8A | Pixel 451 (2,14) = FDAB88 | Pixel 452 (3,14) = 732D26 | Pixel 453 (4,14) = FDB08C | Pixel 454 (5,14) = FDAF8B | Pixel 455 (6,14) = FDAE8B | Pixel 456 (7,14) = FDAF8B | Pixel 457 (8,14) = 83392E | Pixel 458 (9,14) = FAFAFC | Pixel 459 (10,14) = FAFAFC | Pixel 460 (11,14) = FAFAFC | Pixel 461 (12,14) = FBFAFC | Pixel 462 (13,14) = F8F5F5 | Pixel 463 (14,14) = FEAF8B | Pixel 464 (15,14) = CE735A | Pixel 465 (16,14) = CF8468 | Pixel 466 (17,14) = 0A0911 | Pixel 467 (18,14) = 06060C | Pixel 468 (19,14) = E79A8C | Pixel 469 (20,14) = 0A0603 | Pixel 470 (21,14) = 543A3B | Pixel 471 (22,14) = C08778 | Pixel 472 (23,14) = FFD9C3 | Pixel 473 (24,14) = 030203 | Pixel 474 (25,14) = 090811 | Pixel 475 (26,14) = 1F2142 | Pixel 476 (27,14) = 0A0912 | Pixel 477 (28,14) = 0B0A13 | Pixel 478 (29,14) = 202243 | Pixel 479 (30,14) = 0A0912 | Pixel 480 (31,14) = 0B0A11
Pixel 481 (0,15) = F5B58D | Pixel 482 (1,15) = FEAE8A | Pixel 483 (2,15) = FDAF8B | Pixel 484 (3,15) = FDB08C | Pixel 485 (4,15) = FDAD8A | Pixel 486 (5,15) = FDAE8A | Pixel 487 (6,15) = FDAF8B | Pixel 488 (7,15) = FDAF8B | Pixel 489 (8,15) = FDAD8A | Pixel 490 (9,15) = F9F9FC | Pixel 491 (10,15) = FAFAFC | Pixel 492 (11,15) = FAFAFC | Pixel 493 (12,15) = FAFAFD | Pixel 494 (13,15) = FDAF8B | Pixel 495 (14,15) = FDAF8B | Pixel 496 (15,15) = FDAA87 | Pixel 497 (16,15) = 816D49 | Pixel 498 (17,15) = 090810 | Pixel 499 (18,15) = 000000 | Pixel 500 (19,15) = 020000 | Pixel 501 (20,15) = F8F9FB | Pixel 502 (21,15) = F9F9FC | Pixel 503 (22,15) = 020101 | Pixel 504 (23,15) = FED5BE | Pixel 505 (24,15) = 090509 | Pixel 506 (25,15) = E28C80 | Pixel 507 (26,15) = 0A0911 | Pixel 508 (27,15) = 0A0912 | Pixel 509 (28,15) = 202243 | Pixel 510 (29,15) = 202143 | Pixel 511 (30,15) = 090811 | Pixel 512 (31,15) = 0B0A12
Pixel 513 (0,16) = F4B58D | Pixel 514 (1,16) = FDAA87 | Pixel 515 (2,16) = 782F26 | Pixel 516 (3,16) = FDAE8A | Pixel 517 (4,16) = FDAE8B | Pixel 518 (5,16) = FDAF8B | Pixel 519 (6,16) = FDAE8B | Pixel 520 (7,16) = FDAE8A | Pixel 521 (8,16) = EC7C63 | Pixel 522 (9,16) = E7846A | Pixel 523 (10,16) = 381715 | Pixel 524 (11,16) = 633432 | Pixel 525 (12,16) = D78D7F | Pixel 526 (13,16) = FDAE8A | Pixel 527 (14,16) = FDAF8B | Pixel 528 (15,16) = FDAB89 | Pixel 529 (16,16) = 826E48 | Pixel 530 (17,16) = 050409 | Pixel 531 (18,16) = 010000 | Pixel 532 (19,16) = FAFAFC | Pixel 533 (20,16) = FAFAFC | Pixel 534 (21,16) = FAFAFC | Pixel 535 (22,16) = F8F8FC | Pixel 536 (23,16) = 020302 | Pixel 537 (24,16) = 020102 | Pixel 538 (25,16) = F2AB98 | Pixel 539 (26,16) = 0A0912 | Pixel 540 (27,16) = 0A0912 | Pixel 541 (28,16) = 202244 | Pixel 542 (29,16) = 0A0A12 | Pixel 543 (30,16) = 0A0911 | Pixel 544 (31,16) = 0B0A11
Pixel 545 (0,17) = F4B38D | Pixel 546 (1,17) = FDAE8A | Pixel 547 (2,17) = FDAF8C | Pixel 548 (3,17) = FDAF8C | Pixel 549 (4,17) = FDAF8C | Pixel 550 (5,17) = FDAF8B | Pixel 551 (6,17) = FDB08B | Pixel 552 (7,17) = FDAF8B | Pixel 553 (8,17) = FDAF8C | Pixel 554 (9,17) = FDAE8B | Pixel 555 (10,17) = FDAE8B | Pixel 556 (11,17) = FDAE8B | Pixel 557 (12,17) = FDAF8C | Pixel 558 (13,17) = FDAF8B | Pixel 559 (14,17) = FEB08C | Pixel 560 (15,17) = FFAE88 | Pixel 561 (16,17) = 040302 | Pixel 562 (17,17) = 050000 | Pixel 563 (18,17) = FED5C0 | Pixel 564 (19,17) = 000000 | Pixel 565 (20,17) = FAFAFC | Pixel 566 (21,17) = FAFAFC | Pixel 567 (22,17) = FAFAFC | Pixel 568 (23,17) = 303137 | Pixel 569 (24,17) = 080505 | Pixel 570 (25,17) = F5B6A3 | Pixel 571 (26,17) = 0A0912 | Pixel 572 (27,17) = 0A0912 | Pixel 573 (28,17) = 212345 | Pixel 574 (29,17) = 0A0913 | Pixel 575 (30,17) = 0A0911 | Pixel 576 (31,17) = 0B0A12
Pixel 577 (0,18) = F5B38C | Pixel 578 (1,18) = FDAE8B | Pixel 579 (2,18) = FDAF8C | Pixel 580 (3,18) = FDAF8B | Pixel 581 (4,18) = FCAE8B | Pixel 582 (5,18) = FDAF8C | Pixel 583 (6,18) = FDAF8B | Pixel 584 (7,18) = FDAE8B | Pixel 585 (8,18) = FDAF8C | Pixel 586 (9,18) = FDAF8C | Pixel 587 (10,18) = FEB08C | Pixel 588 (11,18) = FEB18D | Pixel 589 (12,18) = FDAF8C | Pixel 590 (13,18) = FDAE8B | Pixel 591 (14,18) = FBAF8C | Pixel 592 (15,18) = 040101 | Pixel 593 (16,18) = 020000 | Pixel 594 (17,18) = FED6C1 | Pixel 595 (18,18) = FED5C0 | Pixel 596 (19,18) = FAF9FC | Pixel 597 (20,18) = F9F9FC | Pixel 598 (21,18) = FAF9FC | Pixel 599 (22,18) = F8F8FA | Pixel 600 (23,18) = FAC6B0 | Pixel 601 (24,18) = FCCEB8 | Pixel 602 (25,18) = E69A90 | Pixel 603 (26,18) = 0A0911 | Pixel 604 (27,18) = 0B0A12 | Pixel 605 (28,18) = 202142 | Pixel 606 (29,18) = 0A0912 | Pixel 607 (30,18) = 0A0912 | Pixel 608 (31,18) = 0A0911
Pixel 609 (0,19) = EE8368 | Pixel 610 (1,19) = FDAE8B | Pixel 611 (2,19) = FDAE8B | Pixel 612 (3,19) = FEAF8C | Pixel 613 (4,19) = FDAF8C | Pixel 614 (5,19) = FDAF8B | Pixel 615 (6,19) = FDAF8C | Pixel 616 (7,19) = FDAF8C | Pixel 617 (8,19) = FDAF8C | Pixel 618 (9,19) = FDAE8B | Pixel 619 (10,19) = FDAF8B | Pixel 620 (11,19) = FDAF8C | Pixel 621 (12,19) = FDAE8B | Pixel 622 (13,19) = 070303 | Pixel 623 (14,19) = FED5C0 | Pixel 624 (15,19) = FED6C1 | Pixel 625 (16,19) = FED6C2 | Pixel 626 (17,19) = FED6C2 | Pixel 627 (18,19) = B36B5F | Pixel 628 (19,19) = F9F9FC | Pixel 629 (20,19) = F9F9FB | Pixel 630 (21,19) = 584E5A | Pixel 631 (22,19) = EBA894 | Pixel 632 (23,19) = FED5C0 | Pixel 633 (24,19) = FED5C1 | Pixel 634 (25,19) = 030203 | Pixel 635 (26,19) = 0A0912 | Pixel 636 (27,19) = 0A0A12 | Pixel 637 (28,19) = 202142 | Pixel 638 (29,19) = 0A0A11 | Pixel 639 (30,19) = 0A0912 | Pixel 640 (31,19) = 0B0A12
Pixel 641 (0,20) = EE8066 | Pixel 642 (1,20) = FDAF8C | Pixel 643 (2,20) = FDAF8B | Pixel 644 (3,20) = FDAE8A | Pixel 645 (4,20) = FDAE8B | Pixel 646 (5,20) = FDAD8A | Pixel 647 (6,20) = FDAE8A | Pixel 648 (7,20) = FEAF8C | Pixel 649 (8,20) = FEB08C | Pixel 650 (9,20) = FDAF8B | Pixel 651 (10,20) = FEB18D | Pixel 652 (11,20) = FDAF8B | Pixel 653 (12,20) = FDAF8C | Pixel 654 (13,20) = 0B0101 | Pixel 655 (14,20) = FED5C1 | Pixel 656 (15,20) = FED6C1 | Pixel 657 (16,20) = FED5C1 | Pixel 658 (17,20) = FDD1BC | Pixel 659 (18,20) = FBC9B4 | Pixel 660 (19,20) = 51454D | Pixel 661 (20,20) = 5E474B | Pixel 662 (21,20) = EDAA96 | Pixel 663 (22,20) = FED6C1 | Pixel 664 (23,20) = FED6C1 | Pixel 665 (24,20) = FED6C1 | Pixel 666 (25,20) = 0A0911 | Pixel 667 (26,20) = 0A0910 | Pixel 668 (27,20) = 0C0B12 | Pixel 669 (28,20) = 0A0911 | Pixel 670 (29,20) = 0A0912 | Pixel 671 (30,20) = 0A0912 | Pixel 672 (31,20) = 0B0A11
Pixel 673 (0,21) = EF8268 | Pixel 674 (1,21) = FBA383 | Pixel 675 (2,21) = FDAE8B | Pixel 676 (3,21) = FDAF8B | Pixel 677 (4,21) = FDAE8B | Pixel 678 (5,21) = FDAE8B | Pixel 679 (6,21) = FDAE8A | Pixel 680 (7,21) = FDAF8C | Pixel 681 (8,21) = FDAF8B | Pixel 682 (9,21) = FDAF8B | Pixel 683 (10,21) = FCAF8A | Pixel 684 (11,21) = FDAF8B | Pixel 685 (12,21) = FDAF8C | Pixel 686 (13,21) = FDAD8A | Pixel 687 (14,21) = 030101 | Pixel 688 (15,21) = A85849 | Pixel 689 (16,21) = FED6C1 | Pixel 690 (17,21) = FED6C1 | Pixel 691 (18,21) = FED5C0 | Pixel 692 (19,21) = FDD3BE | Pixel 693 (20,21) = FED6C1 | Pixel 694 (21,21) = FED6C1 | Pixel 695 (22,21) = FED6C1 | Pixel 696 (23,21) = FED5C1 | Pixel 697 (24,21) = 060205 | Pixel 698 (25,21) = 0A0911 | Pixel 699 (26,21) = 060509 | Pixel 700 (27,21) = 050307 | Pixel 701 (28,21) = 0A0912 | Pixel 702 (29,21) = 0A0912 | Pixel 703 (30,21) = 0A0912 | Pixel 704 (31,21) = 0B0A11
Pixel 705 (0,22) = F0836A | Pixel 706 (1,22) = F48D70 | Pixel 707 (2,22) = FDAE8B | Pixel 708 (3,22) = FDAD8A | Pixel 709 (4,22) = FDAE8B | Pixel 710 (5,22) = FDAF8B | Pixel 711 (6,22) = FDAF8B | Pixel 712 (7,22) = FCAE8B | Pixel 713 (8,22) = FDAE8B | Pixel 714 (9,22) = FDAE8B | Pixel 715 (10,22) = FDAF8B | Pixel 716 (11,22) = FDAF8C | Pixel 717 (12,22) = FDAF8C | Pixel 718 (13,22) = FDAE8B | Pixel 719 (14,22) = 030101 | Pixel 720 (15,22) = EA9F8F | Pixel 721 (16,22) = FED6C2 | Pixel 722 (17,22) = FED6C1 | Pixel 723 (18,22) = FED5C1 | Pixel 724 (19,22) = FED6C1 | Pixel 725 (20,22) = FED6C1 | Pixel 726 (21,22) = FED6C1 | Pixel 727 (22,22) = FED6C1 | Pixel 728 (23,22) = FED6C1 | Pixel 729 (24,22) = 010001 | Pixel 730 (25,22) = 0A0911 | Pixel 731 (26,22) = EFA397 | Pixel 732 (27,22) = 040306 | Pixel 733 (28,22) = 0B0A12 | Pixel 734 (29,22) = 0B0A12 | Pixel 735 (30,22) = 202345 | Pixel 736 (31,22) = 0B0A11
Pixel 737 (0,23) = F08668 | Pixel 738 (1,23) = F18166 | Pixel 739 (2,23) = F18067 | Pixel 740 (3,23) = FDAD8A | Pixel 741 (4,23) = FDAE8B | Pixel 742 (5,23) = FDAF8C | Pixel 743 (6,23) = FDAE8B | Pixel 744 (7,23) = FDAE8B | Pixel 745 (8,23) = FDAE8B | Pixel 746 (9,23) = FDAF8C | Pixel 747 (10,23) = FDAF8C | Pixel 748 (11,23) = FDAF8C | Pixel 749 (12,23) = FDAF8A | Pixel 750 (13,23) = 030000 | Pixel 751 (14,23) = FED6C1 | Pixel 752 (15,23) = FED6C2 | Pixel 753 (16,23) = FED6C2 | Pixel 754 (17,23) = FED6C2 | Pixel 755 (18,23) = FDD5C0 | Pixel 756 (19,23) = FED5C1 | Pixel 757 (20,23) = FED9C5 | Pixel 758 (21,23) = FED5C1 | Pixel 759 (22,23) = FED6C1 | Pixel 760 (23,23) = FED6C1 | Pixel 761 (24,23) = 0A0810 | Pixel 762 (25,23) = 040303 | Pixel 763 (26,23) = EEA89B | Pixel 764 (27,23) = 0B0912 | Pixel 765 (28,23) = 0A0912 | Pixel 766 (29,23) = 0B0A12 | Pixel 767 (30,23) = 1F2244 | Pixel 768 (31,23) = 0B0A11
Pixel 769 (0,24) = F08667 | Pixel 770 (1,24) = F28368 | Pixel 771 (2,24) = F08167 | Pixel 772 (3,24) = FDAE8B | Pixel 773 (4,24) = FCAD8A | Pixel 774 (5,24) = FCAD8B | Pixel 775 (6,24) = FCAD8A | Pixel 776 (7,24) = FDAE8B | Pixel 777 (8,24) = FDAE8A | Pixel 778 (9,24) = FDAE8B | Pixel 779 (10,24) = FDAF8C | Pixel 780 (11,24) = FDAF8D | Pixel 781 (12,24) = FCAE8A | Pixel 782 (13,24) = FED6C1 | Pixel 783 (14,24) = FED6C2 | Pixel 784 (15,24) = FED7C2 | Pixel 785 (16,24) = FED6C2 | Pixel 786 (17,24) = FED5C1 | Pixel 787 (18,24) = FED6C1 | Pixel 788 (19,24) = FDD5C0 | Pixel 789 (20,24) = FED6C2 | Pixel 790 (21,24) = FED6C2 | Pixel 791 (22,24) = FED6C1 | Pixel 792 (23,24) = 090707 | Pixel 793 (24,24) = FACFB9 | Pixel 794 (25,24) = E89A90 | Pixel 795 (26,24) = 010103 | Pixel 796 (27,24) = 0B0912 | Pixel 797 (28,24) = 0B0A13 | Pixel 798 (29,24) = 0A0912 | Pixel 799 (30,24) = 212547 | Pixel 800 (31,24) = 0B0A12
Pixel 801 (0,25) = F18165 | Pixel 802 (1,25) = C5543F | Pixel 803 (2,25) = F18066 | Pixel 804 (3,25) = FDB08D | Pixel 805 (4,25) = FDAE8B | Pixel 806 (5,25) = FDAF8C | Pixel 807 (6,25) = FDAF8B | Pixel 808 (7,25) = FCAE8B | Pixel 809 (8,25) = FDAE8B | Pixel 810 (9,25) = FDAF8B | Pixel 811 (10,25) = FDAE8A | Pixel 812 (11,25) = FDAF8C | Pixel 813 (12,25) = FDAF8B | Pixel 814 (13,25) = 050100 | Pixel 815 (14,25) = FED6C1 | Pixel 816 (15,25) = FDD5C1 | Pixel 817 (16,25) = FED6C2 | Pixel 818 (17,25) = FED6C1 | Pixel 819 (18,25) = FED5C1 | Pixel 820 (19,25) = FED6C1 | Pixel 821 (20,25) = FED6C1 | Pixel 822 (21,25) = FED5C1 | Pixel 823 (22,25) = FED5C1 | Pixel 824 (23,25) = FDD9C6 | Pixel 825 (24,25) = FED4BF | Pixel 826 (25,25) = FED6C1 | Pixel 827 (26,25) = 050207 | Pixel 828 (27,25) = 0B0A12 | Pixel 829 (28,25) = 0A0911 | Pixel 830 (29,25) = 212547 | Pixel 831 (30,25) = 0A0912 | Pixel 832 (31,25) = 0B0A12
Pixel 833 (0,26) = A64632 | Pixel 834 (1,26) = F28266 | Pixel 835 (2,26) = F28367 | Pixel 836 (3,26) = F18267 | Pixel 837 (4,26) = FBAB8A | Pixel 838 (5,26) = FDAF8B | Pixel 839 (6,26) = FCAE8B | Pixel 840 (7,26) = FDAE8B | Pixel 841 (8,26) = FDAF8B | Pixel 842 (9,26) = FDAF8B | Pixel 843 (10,26) = FCAD8B | Pixel 844 (11,26) = FDAF8C | Pixel 845 (12,26) = FDAF8C | Pixel 846 (13,26) = FDAF8B | Pixel 847 (14,26) = FCD4C1 | Pixel 848 (15,26) = FED6C2 | Pixel 849 (16,26) = FED6C2 | Pixel 850 (17,26) = FED6C1 | Pixel 851 (18,26) = FED5C0 | Pixel 852 (19,26) = FED6C1 | Pixel 853 (20,26) = FED6C1 | Pixel 854 (21,26) = FED5C1 | Pixel 855 (22,26) = F3B19D | Pixel 856 (23,26) = FDD6C1 | Pixel 857 (24,26) = FED6C1 | Pixel 858 (25,26) = FED6C1 | Pixel 859 (26,26) = 0A0911 | Pixel 860 (27,26) = 0A0911 | Pixel 861 (28,26) = D99187 | Pixel 862 (29,26) = 07060B | Pixel 863 (30,26) = 0A0912 | Pixel 864 (31,26) = 0B0A12
Pixel 865 (0,27) = EE8367 | Pixel 866 (1,27) = EF7F64 | Pixel 867 (2,27) = AB4835 | Pixel 868 (3,27) = F28368 | Pixel 869 (4,27) = F18267 | Pixel 870 (5,27) = FCAD89 | Pixel 871 (6,27) = FDAF8B | Pixel 872 (7,27) = FDAF8B | Pixel 873 (8,27) = FDAE8A | Pixel 874 (9,27) = FCAE8B | Pixel 875 (10,27) = FDAE8B | Pixel 876 (11,27) = FDAE8B | Pixel 877 (12,27) = F28165 | Pixel 878 (13,27) = 0E0805 | Pixel 879 (14,27) = FED6C2 | Pixel 880 (15,27) = FED6C1 | Pixel 881 (16,27) = FED6C1 | Pixel 882 (17,27) = FED6C2 | Pixel 883 (18,27) = FED6C1 | Pixel 884 (19,27) = FED6C1 | Pixel 885 (20,27) = FED6C2 | Pixel 886 (21,27) = FED5C1 | Pixel 887 (22,27) = FED6C1 | Pixel 888 (23,27) = FED6C2 | Pixel 889 (24,27) = FED6C2 | Pixel 890 (25,27) = 060306 | Pixel 891 (26,27) = 0A0912 | Pixel 892 (27,27) = 0A0911 | Pixel 893 (28,27) = E79890 | Pixel 894 (29,27) = 0A0912 | Pixel 895 (30,27) = 0A0912 | Pixel 896 (31,27) = E6988F
Pixel 897 (0,28) = 010100 | Pixel 898 (1,28) = F38268 | Pixel 899 (2,28) = F38468 | Pixel 900 (3,28) = F28368 | Pixel 901 (4,28) = F28167 | Pixel 902 (5,28) = F07F65 | Pixel 903 (6,28) = F28065 | Pixel 904 (7,28) = FDAE8B | Pixel 905 (8,28) = FDAE8B | Pixel 906 (9,28) = FDAE8A | Pixel 907 (10,28) = FDAD89 | Pixel 908 (11,28) = FFB08C | Pixel 909 (12,28) = 030000 | Pixel 910 (13,28) = AE9685 | Pixel 911 (14,28) = FDD5C0 | Pixel 912 (15,28) = FED5C1 | Pixel 913 (16,28) = FED6C1 | Pixel 914 (17,28) = FED6C1 | Pixel 915 (18,28) = FED6C1 | Pixel 916 (19,28) = FED6C1 | Pixel 917 (20,28) = FED6C2 | Pixel 918 (21,28) = FED6C2 | Pixel 919 (22,28) = FED6C1 | Pixel 920 (23,28) = FED6C1 | Pixel 921 (24,28) = FED6C1 | Pixel 922 (25,28) = 090810 | Pixel 923 (26,28) = 08050B | Pixel 924 (27,28) = E89A90 | Pixel 925 (28,28) = 08070C | Pixel 926 (29,28) = 0A0912 | Pixel 927 (30,28) = E89C93 | Pixel 928 (31,28) = E6998F
Pixel 929 (0,29) = A8A2BB | Pixel 930 (1,29) = 000000 | Pixel 931 (2,29) = 020000 | Pixel 932 (3,29) = F28267 | Pixel 933 (4,29) = F28369 | Pixel 934 (5,29) = F28167 | Pixel 935 (6,29) = F28167 | Pixel 936 (7,29) = F28167 | Pixel 937 (8,29) = FCAE8A | Pixel 938 (9,29) = FDAD8A | Pixel 939 (10,29) = FDAD8A | Pixel 940 (11,29) = 0C0004 | Pixel 941 (12,29) = BEC7FA | Pixel 942 (13,29) = AB9280 | Pixel 943 (14,29) = FED6C1 | Pixel 944 (15,29) = FED5C0 | Pixel 945 (16,29) = FED6C1 | Pixel 946 (17,29) = FED6C1 | Pixel 947 (18,29) = FED6C1 | Pixel 948 (19,29) = FED6C1 | Pixel 949 (20,29) = FED6C1 | Pixel 950 (21,29) = FED5C1 | Pixel 951 (22,29) = FED6C1 | Pixel 952 (23,29) = E18F89 | Pixel 953 (24,29) = 050406 | Pixel 954 (25,29) = 0A0911 | Pixel 955 (26,29) = EA9A91 | Pixel 956 (27,29) = E89990 | Pixel 957 (28,29) = 08070F | Pixel 958 (29,29) = E79A91 | Pixel 959 (30,29) = E6978E | Pixel 960 (31,29) = E79A92
Pixel 961 (0,30) = ADA8C0 | Pixel 962 (1,30) = AAA2BE | Pixel 963 (2,30) = E5E0F1 | Pixel 964 (3,30) = B0A9C4 | Pixel 965 (4,30) = 030201 | Pixel 966 (5,30) = 040201 | Pixel 967 (6,30) = F38268 | Pixel 968 (7,30) = F28268 | Pixel 969 (8,30) = F28167 | Pixel 970 (9,30) = F38569 | Pixel 971 (10,30) = 62392F | Pixel 972 (11,30) = BEC7F9 | Pixel 973 (12,30) = 010001 | Pixel 974 (13,30) = FED6C2 | Pixel 975 (14,30) = FED6C2 | Pixel 976 (15,30) = FED6C2 | Pixel 977 (16,30) = FED6C1 | Pixel 978 (17,30) = FED6C2 | Pixel 979 (18,30) = FED6C1 | Pixel 980 (19,30) = FED6C1 | Pixel 981 (20,30) = FED5C1 | Pixel 982 (21,30) = FED6C1 | Pixel 983 (22,30) = FED6C1 | Pixel 984 (23,30) = EDA595 | Pixel 985 (24,30) = 060509 | Pixel 986 (25,30) = E5968E | Pixel 987 (26,30) = E79990 | Pixel 988 (27,30) = 080408 | Pixel 989 (28,30) = E5978E | Pixel 990 (29,30) = E5968E | Pixel 991 (30,30) = E6978F | Pixel 992 (31,30) = E99D94
Pixel 993 (0,31) = 575863 | Pixel 994 (1,31) = 5B5864 | Pixel 995 (2,31) = 87888F | Pixel 996 (3,31) = 85878F | Pixel 997 (4,31) = 625F6B | Pixel 998 (5,31) = 5C5A65 | Pixel 999 (6,31) = 000001 | Pixel 1000 (7,31) = 010000 | Pixel 1001 (8,31) = 824536 | Pixel 1002 (9,31) = 7D4031 | Pixel 1003 (10,31) = 636983 | Pixel 1004 (11,31) = 656D84 | Pixel 1005 (12,31) = 000000 | Pixel 1006 (13,31) = 918371 | Pixel 1007 (14,31) = 928573 | Pixel 1008 (15,31) = 928473 | Pixel 1009 (16,31) = 908271 | Pixel 1010 (17,31) = 867A69 | Pixel 1011 (18,31) = 8D806E | Pixel 1012 (19,31) = 8A7D6C | Pixel 1013 (20,31) = 8D7F6D | Pixel 1014 (21,31) = 897C6A | Pixel 1015 (22,31) = 856455 | Pixel 1016 (23,31) = 81564B | Pixel 1017 (24,31) = 020102 | Pixel 1018 (25,31) = 835951 | Pixel 1019 (26,31) = 7C564D | Pixel 1020 (27,31) = 020101 | Pixel 1021 (28,31) = 7D554C | Pixel 1022 (29,31) = 80564D | Pixel 1023 (30,31) = 7F554D | Pixel 1024 (31,31) = 895C52
        ]]
    }
}
-- ⬆⬆⬆ FIM DOS SLOTS ⬆⬆⬆

local PLAYLISTS = {"Todas", "Aleatórias", "NSFW", "Memes", "Players"}

local selectedMap = nil
local selectedArtName = ""
local selectedArtSize = "32x32"
local isPainting = false
local currentPlaylist = "Todas"

local remote = game.ReplicatedStorage:FindFirstChild("UpdateBoard") or game.Workspace:FindFirstChild("UpdateBoard", true)

-- ======================
-- DETECÇÃO AUTOMÁTICA DE TAMANHO
-- ======================
local function getArtSize(mapText)
    local maxPixel = 0
    for idx in mapText:gmatch("Pixel%s+(%d+)") do
        local n = tonumber(idx)
        if n and n > maxPixel then maxPixel = n end
    end
    if maxPixel <= 256 then
        return 16
    else
        return 32
    end
end

-- ======================
-- UTILITÁRIOS DINÂMICOS
-- ======================
local function logicalToBoardIndex(pixel)
    local zero = pixel - 1
    local y = math.floor(zero / currentGRID)
    local x = zero % currentGRID
    local boardIdx = y * currentGRID + ((currentGRID - 1) - x) + 1
    return boardIdx
end

local function getMyBoard()
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj.Name == "1" and obj:IsA("BasePart") and obj.Parent:FindFirstChild(tostring(currentTOTAL)) then
            return obj.Parent
        end
    end
    return nil
end

local function parseTextToArt(text)
    local art = {}
    for idx, hex in text:gmatch("Pixel%s+(%d+)[^=]*=%s*([A-Fa-f0-9]+)") do
        local n = tonumber(idx)
        if n and n >= 1 and n <= currentTOTAL then 
            art[n] = hex:upper() 
        end
    end
    return art
end

local function hexToColor3(hex)
    local r = tonumber(hex:sub(1,2),16) or 255
    local g = tonumber(hex:sub(3,4),16) or 255
    local b = tonumber(hex:sub(5,6),16) or 255
    return Color3.fromRGB(r, g, b)
end

-- ======================
-- VERIFICAÇÃO DE STATUS
-- ======================
local function checkArtStatus(board, artData, setProgress)
    if not board or not artData then 
        setProgress("Aguardando...")
        return 
    end

    local needUpdate = 0
    for i, desiredHex in pairs(artData) do
        local boardIdx = logicalToBoardIndex(i)
        local pixelPart = board:FindFirstChild(tostring(boardIdx))
        if pixelPart and pixelPart:IsA("BasePart") then
            local targetColor = hexToColor3(desiredHex)
            local diff = (pixelPart.Color.R - targetColor.R)^2 + 
                         (pixelPart.Color.G - targetColor.G)^2 + 
                         (pixelPart.Color.B - targetColor.B)^2
            if diff > 0.001 then
                needUpdate = needUpdate + 1
            end
        end
    end

    if needUpdate == 0 then
        setProgress("Arte Feita ✅")
    else
        setProgress("Pronto para pintar!")
    end
end

-- ======================
-- LOOP DE PINTURA (DINÂMICO)
-- ======================
local function startSmartPaint(updateBar, setProgress)
    if isPainting or not selectedMap or not remote then 
        setProgress("❌ SEM ARTE SELECIONADA")
        task.wait(1.5)
        checkArtStatus(getMyBoard(), parseTextToArt(selectedMap), setProgress)
        return 
    end
    
    isPainting = true
    local board = getMyBoard()
    local artData = parseTextToArt(selectedMap)
    
    local needUpdate = {}
    setProgress("🔍 Escaneando quadro...")

    if board then
        for i, desiredHex in pairs(artData) do
            local boardIdx = logicalToBoardIndex(i)
            local pixelPart = board:FindFirstChild(tostring(boardIdx))
            if pixelPart and pixelPart:IsA("BasePart") then
                local targetColor = hexToColor3(desiredHex)
                local diff = (pixelPart.Color.R - targetColor.R)^2 + 
                             (pixelPart.Color.G - targetColor.G)^2 + 
                             (pixelPart.Color.B - targetColor.B)^2
                if diff > 0.001 then
                    table.insert(needUpdate, {id = tostring(boardIdx), color = desiredHex})
                end
            end
        end
    else
        setProgress("❌ QUADRO NÃO ENCONTRADO")
        task.wait(2)
        checkArtStatus(board, artData, setProgress)
        isPainting = false
        return
    end

    local totalToPaint = #needUpdate
    if totalToPaint == 0 then
        setProgress("Arte Feita ✅")
        updateBar(1)
        task.wait(1.5)
        isPainting = false
        return
    end

    local packet = {}
    local painted = 0

    for i, data in ipairs(needUpdate) do
        packet[data.id] = data.color
        painted = i
        local percent = painted / totalToPaint
        updateBar(percent)
        setProgress("Arte Carregando... " .. math.floor(percent * 100) .. "%")

        if #packet >= 128 or i == totalToPaint then
            pcall(function() remote:InvokeServer(packet) end)
            packet = {}
            task.wait(0.02)
        end
    end

    setProgress("Arte Feita ✅")
    updateBar(1)
    task.wait(1.5)
    isPainting = false
end

-- ======================
-- INTERFACE (AGORA DINÂMICA)
-- ======================
local function createGUI()
    if playerGui:FindFirstChild("PixelPainterHUD") then 
        playerGui.PixelPainterHUD:Destroy() 
    end

    local gui = Instance.new("ScreenGui", playerGui)
    gui.Name = "PixelPainterHUD"
    gui.ResetOnSpawn = false

    local toggle = Instance.new("TextButton", gui)
    toggle.Size = UDim2.new(0, 40, 0, 40)
    toggle.Position = UDim2.new(1, -50, 0, 20)
    toggle.Text = "🎨"
    toggle.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
    toggle.TextColor3 = Color3.new(1,1,1)
    Instance.new("UICorner", toggle)

    local main = Instance.new("Frame", gui)
    main.Size = UDim2.new(0, 280, 0, 325)
    main.AnchorPoint = Vector2.new(1, 0.5)
    main.Position = UDim2.new(1, -10, 0.5, 0)
    main.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
    main.BackgroundTransparency = 0.15
    main.Visible = false
    main.Active = true
    main.Draggable = true
    Instance.new("UICorner", main)

    toggle.MouseButton1Click:Connect(function() main.Visible = not main.Visible end)

    -- Playlists (CORRIGIDO PARA ROLAGEM HORIZONTAL)
    local plFrame = Instance.new("ScrollingFrame", main)
    plFrame.Size = UDim2.new(1, -20, 0, 30)
    plFrame.Position = UDim2.new(0, 10, 0, 10)
    plFrame.BackgroundTransparency = 1
    plFrame.ScrollBarThickness = 0
    plFrame.CanvasSize = UDim2.new(0, 0, 0, 0) -- Reseta o tamanho base
    plFrame.AutomaticCanvasSize = Enum.AutomaticSize.X -- Cresce automaticamente na horizontal
    plFrame.ScrollingDirection = Enum.ScrollingDirection.X -- Força a rolagem horizontal
    
    local plLayout = Instance.new("UIListLayout", plFrame)
    plLayout.FillDirection = Enum.FillDirection.Horizontal
    plLayout.Padding = UDim.new(0, 5)
    plLayout.SortOrder = Enum.SortOrder.LayoutOrder

    -- Scroll de artes (CORRIGIDO PARA ROLAGEM VERTICAL INFINITA)
    local artScroll = Instance.new("ScrollingFrame", main)
    artScroll.Size = UDim2.new(0, 120, 0, 200)
    artScroll.Position = UDim2.new(0, 10, 0, 50)
    artScroll.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
    artScroll.BackgroundTransparency = 0.3
    artScroll.ScrollBarThickness = 2
    artScroll.CanvasSize = UDim2.new(0, 0, 0, 0) -- Reseta o tamanho base
    artScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y -- Cresce automaticamente na vertical
    artScroll.ScrollingDirection = Enum.ScrollingDirection.Y -- Força a rolagem vertical
    
    Instance.new("UIListLayout", artScroll).Padding = UDim.new(0, 2)

    -- Preview (será recriado dinamicamente)
    local previewFrame = Instance.new("Frame", main)
    previewFrame.Size = UDim2.new(0, 130, 0, 130)
    previewFrame.Position = UDim2.new(0, 140, 0, 50)
    previewFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    previewFrame.BackgroundTransparency = 0.2

    local previewGrid = Instance.new("UIGridLayout", previewFrame)
    previewGrid.CellPadding = UDim2.new(0, 0, 0, 0)

    local pixels = {}

    -- Barra e botão
    local progBg = Instance.new("Frame", main)
    progBg.Size = UDim2.new(0, 130, 0, 15)
    progBg.Position = UDim2.new(0, 140, 0, 190)
    progBg.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
    Instance.new("UICorner", progBg)

    local progBar = Instance.new("Frame", progBg)
    progBar.Size = UDim2.new(0, 0, 1, 0)
    progBar.BackgroundColor3 = Color3.fromRGB(0, 255, 120)
    Instance.new("UICorner", progBar)

    local progTxt = Instance.new("TextLabel", progBg)
    progTxt.Size = UDim2.new(1, 0, 1, 0)
    progTxt.BackgroundTransparency = 1
    progTxt.Text = "Aguardando..."
    progTxt.TextColor3 = Color3.new(1,1,1)
    progTxt.TextSize = 11
    progTxt.Font = Enum.Font.GothamSemibold

    local startBtn = Instance.new("TextButton", main)
    startBtn.Size = UDim2.new(0, 130, 0, 35)
    startBtn.Position = UDim2.new(0, 140, 0, 215)
    startBtn.Text = "INICIAR ARTE"
    startBtn.BackgroundColor3 = Color3.fromRGB(50, 150, 50)
    startBtn.TextColor3 = Color3.new(1,1,1)
    startBtn.TextSize = 13
    Instance.new("UICorner", startBtn)

    -- Info
    local infoFrame = Instance.new("Frame", main)
    infoFrame.Size = UDim2.new(0, 130, 0, 75)
    infoFrame.Position = UDim2.new(0, 140, 0, 255)
    infoFrame.BackgroundTransparency = 1

    local infoLabel = Instance.new("TextLabel", infoFrame)
    infoLabel.Size = UDim2.new(1, 0, 1, 0)
    infoLabel.BackgroundTransparency = 1
    infoLabel.TextColor3 = Color3.new(0.9, 0.9, 0.9)
    infoLabel.TextSize = 12.5
    infoLabel.Font = Enum.Font.GothamMedium
    infoLabel.TextXAlignment = Enum.TextXAlignment.Left
    infoLabel.TextYAlignment = Enum.TextYAlignment.Top
    infoLabel.TextWrapped = true

    local function updateBar(percent)
        progBar.Size = UDim2.new(math.clamp(percent, 0, 1), 0, 1, 0)
    end

    local function setProgress(txt)
        progTxt.Text = txt
    end

    local function updateInfo()
        local dataHoje = os.date("%d/%m/%Y")
        infoLabel.Text = "Nome: " .. selectedArtName .. "\nAdicionada em: " .. dataHoje .. "\nTamanho: " .. selectedArtSize
    end

    local function createPreview(size)
        -- Limpa preview anterior
        for _, child in ipairs(previewFrame:GetChildren()) do
            if child:IsA("Frame") then child:Destroy() end
        end
        pixels = {}

        previewGrid.CellSize = size == 16 and UDim2.new(0, 8, 0, 8) or UDim2.new(0, 4, 0, 4)

        local total = size * size
        for i = 1, total do
            local p = Instance.new("Frame", previewFrame)
            p.BorderSizePixel = 0
            p.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
            pixels[i] = p
        end
    end

    local function updatePreview(mapText)
        local art = {}
        local total = currentTOTAL
        for i = 1, total do art[i] = "FFFFFF" end

        for idx, hex in mapText:gmatch("Pixel%s+(%d+)[^=]*=%s*([A-Fa-f0-9]+)") do
            local n = tonumber(idx)
            if n then art[n] = hex:upper() end
        end

        for i = 1, #pixels do
            if art[i] then
                pixels[i].BackgroundColor3 = Color3.fromHex(art[i])
            end
        end
    end

    startBtn.MouseButton1Click:Connect(function()
        startSmartPaint(updateBar, setProgress)
    end)

    -- Carregar artes
    local function loadArts()
        for _, c in ipairs(artScroll:GetChildren()) do 
            if c:IsA("TextButton") then c:Destroy() end 
        end

        for _, art in ipairs(ARTS) do
            if currentPlaylist == "Todas" or art.playlist == currentPlaylist then
                local btn = Instance.new("TextButton", artScroll)
                btn.Size = UDim2.new(1, -5, 0, 25)
                btn.Text = art.name
                btn.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
                btn.TextColor3 = Color3.new(1,1,1)
                btn.TextSize = 10
                Instance.new("UICorner", btn)

                btn.MouseButton1Click:Connect(function()
                    selectedMap = art.map
                    selectedArtName = art.name
                    
                    local artGrid = getArtSize(art.map)
                    currentGRID = artGrid
                    currentTOTAL = artGrid * artGrid
                    selectedArtSize = artGrid .. "x" .. artGrid

                    createPreview(artGrid)          -- Recria preview com tamanho correto
                    updatePreview(art.map)
                    updateInfo()

                    -- Destaque
                    for _, b in ipairs(artScroll:GetChildren()) do 
                        if b:IsA("TextButton") then b.BackgroundColor3 = Color3.fromRGB(45, 45, 50) end 
                    end
                    btn.BackgroundColor3 = Color3.fromRGB(70, 130, 180)

                    progBar.Size = UDim2.new(0, 0, 1, 0)
                    
                    local board = getMyBoard()
                    local artData = parseTextToArt(selectedMap)
                    checkArtStatus(board, artData, setProgress)
                end)
            end
        end
    end

    -- Playlists
    for _, name in ipairs(PLAYLISTS) do
        local plBtn = Instance.new("TextButton", plFrame)
        plBtn.Size = UDim2.new(0, 75, 1, 0) -- Aumentei a largura levemente
        plBtn.Text = name
        plBtn.TextScaled = true -- Garante que o texto caiba no botão sem sumir
        plBtn.TextWrapped = true
        plBtn.BackgroundColor3 = (name == "Todas") and Color3.fromRGB(70, 130, 180) or Color3.fromRGB(45, 45, 50)
        plBtn.TextColor3 = Color3.new(1,1,1)
        Instance.new("UICorner", plBtn)

        -- Prevenindo que o TextScaled deixe a fonte gigante e feia se sobrar espaço:
        local constraint = Instance.new("UITextSizeConstraint", plBtn)
        constraint.MaxTextSize = 11 

        plBtn.MouseButton1Click:Connect(function()
            currentPlaylist = name
            for _, b in ipairs(plFrame:GetChildren()) do 
                if b:IsA("TextButton") then b.BackgroundColor3 = Color3.fromRGB(45, 45, 50) end 
            end
            plBtn.BackgroundColor3 = Color3.fromRGB(70, 130, 180)
            loadArts()
        end)
    end

    loadArts()
end

createGUI()
