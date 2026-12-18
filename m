Delivery-date: Fri, 18 Dec 2026 14:25:18 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeXxV-003FWp-39
	for lore@lore.pengutronix.de;
	Fri, 18 Dec 2026 14:25:17 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 74DF0205C52
	for <lore@pengutronix.de>; Fri, 18 Dec 2026 14:25:17 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=UVAW25lL;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=yZsyHUmR;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797600317; a=rsa-sha256;
	cv=none;
	b=ZFaHghSr7vCoUczmN/CLTRM0S4qqXR3rdP+zGiQI8F/3Wf7ovg2inDN+OlFawrwQEOwdNn
	5RdaB55NEb3/wwnaAx1za21vhcd/HyyWIYAEWy4/eut5Ruxf+vvefplCxz3EsPsZG2U/kS
	/TiCHbYgyEXJz6IcpIo7R8urISdmLq6h2NzacI6JaaPVQ3CS8yLQ25G4JNoquuBtW2Rlj9
	VsYPlQwnyAsp2wDqrA77P348ye1eVSaqk0fbPwb49sxpX4G7Pcv1AsKzdjPV9+ZVWyKa+m
	09YgJGP+Qb2LKrWpZRMTWrjTMN35Rbk/IhTZs2wToMjmfuEAfBWDLRYEDS7qpw==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=UVAW25lL;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=yZsyHUmR;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797600317;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=tpyR//9sJAAS+JGpJ7Kn1xA6Q9mqJYiIJlgqP4wVluU=;
	b=edjniZc4KdjLpBd+bZNUzz1MvYgDpSkqeGOEFh45hSPZfx+z3butfEr0EOodqleVSbvS09
	+CR8qA+TrmF5iHacr6agv1HJAiSb/7H6yKd8Qy6HGuz5IGcX7ilU9EogTbWdujfMfiKTD/
	fniyCBysknSXHkPR3tYas0sDa29M4FlaHfI51W+zR8QRwCT6tpZTBBUVltuvXKIp0ERP8x
	Z1ZQpAj8gHdztgGx4LbPW5dM8JVYSMGFw11oBl4knookpe+z3ly7fmz47ekq8ffXDsksGj
	d4JJEkSY2jSpR30stoSrKodCfqAIPgWhooxg5WLdWpynPQf4ZLP4oRiH8WVcNg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=tpyR//9sJAAS+JGpJ7Kn1xA6Q9mqJYiIJlgqP4wVluU=; b=UVAW25lL+BoHMnUqjZuCwL5kAR
	D1Pd1z7OJ3M1FtyHKdVIA3dAIgF14jtC85d++lzZx1f9n5oflJj0gkuttWMbWLskt6NKUuHEvhdms
	UTFFUx2Ri8q9WcAjaXxW/kd7jeQ4dusolX7ynW8EbR98hY8y+0jtz9CyaH1y2c3qVb0wp9N96NptG
	/rDgzFZUqDU2qUKa4udqls7fNRokH08hr+3K42lOKmZCqr8XsmRoLYMODOhUcYoE4UwEwUkzMs5zq
	NbpYuBIU49yuQiAqyDhtM99zfuSMp6CEexcmhxA7hprfkNp5DKuJjROzDlRaIYCatubVkTteJlRbb
	0EU/IUjQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXwW-00000002Zps-32Ko;
	Fri, 18 Dec 2026 13:24:16 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXwT-00000002Zoq-3BqZ
	for barebox@lists.infradead.org;
	Fri, 18 Dec 2026 13:24:14 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so1251825f8f.3
        for <barebox@lists.infradead.org>; Fri, 18 Dec 2026 05:24:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797600252; x=1798205052; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tpyR//9sJAAS+JGpJ7Kn1xA6Q9mqJYiIJlgqP4wVluU=;
        b=yZsyHUmRNTERdg72LobaiVxacEP5iCPUuLTmzwb8whVFUhoflvC3EAJOg3LdnGSFZh
         hS0V0ptkiANJdY+9awstn5bbIWjoXS/4FUYvwYly8JbPxfPB/gnjsQ+5EN7LmIxHnXbT
         KhJZivPNShnup0+w4+kfHvQpyt9Dmsfhf6DmWN5p1qJ/7pGSZeZPLCLMpISBJ2YI0L77
         V1XrpJLvLtNoFyRE3QU+B8AuhKg4G8bdHuhGZqwJIu4ke+ei50GsOlTjxEwHwQikZPIa
         cVfiZ14Ml6Asp2QhUWjPrN7EXvMD7eU+jt7yc7TjL6kIex0KlimSoW3hjp/1HNzuC6md
         THnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600252; x=1798205052;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tpyR//9sJAAS+JGpJ7Kn1xA6Q9mqJYiIJlgqP4wVluU=;
        b=BztU21uUEE3wH/4WMAFcqNVKuhV3mHlS4M/7RxiOgJ8lvDyXQoDNHGmWJElCo/N3KK
         7OZCDSQ9/YP4V09rqzaqypzQsTqN1ywNMTbIgzu2gevQ98uVJdDruv4MoKtlfm/3gz5n
         0g8mk04+1bjdh8de6Fxix0okMhoct6c7Q8aP2abApnmxuese8F5oyPfkj9TEraOxGyVK
         3gRPmpFCV51iLIGFLlzSh8YEO+J2Xu5fydlZhgKp3ZZVAsxqIIqOtXV5mBIL13LY1IYP
         Flh0HCZDCv6ASjJn/xP+lur98kT1yNcI+FQBVG7qH+8nJkh81SYxdWJZT8/a9MSxIInD
         r+UQ==
X-Gm-Message-State: AB4q+uHmU7A/pWPE1a5TtZG9Vn95MqOQy/it4rd3TedfzpwPjlCfB7iw
	aTs4pp1kzOtv+mhwqFRyJO+xtccCLC4i8Cb9BddF8i2P67/5bGM+go1IeZ8nXm8l
X-Gm-Gg: AZFdTZcXEk/ZIlT63XuzCX7xLJBSjbZcViXU7WSuMmX560EPr7Ppc0haV+NbM2Ackzd
	wQyn3RxLGJ6NrThAn4zUyn1H6iq3Gq2Hp+0U0coLJgxXDX4jZ18TVIwsuB+gwCe6vQ7qzlS1vfS
	p152gPvHOSuNkwVjokeNtUq9easFvYGu0AgsPd0J2LhpJx245PAN2BsMurH2iN6e+sAn58GJjZO
	9bn1DgJU/Z6nC+nK1v7aut8fxN7Ir/G8gb3ZkBdnumb04soXW0B1dXv3oyN15tccIIl95CIxAAR
	070Z0f+utQq0HQVr6EbXquPXcZlY8QMU1O07MdWlvskGTBRDjuM/E6bt9NwI9ECGoWxR1CnmYXH
	jXxayyPrsvYjM8098IjHvL+y8e/kaxQZr8ObmswF1/+u2YC5/MrWyTnLZhHmYtCHqqfOafGMr5k
	08fX2GVTZOD3mMKdM7O0yC2JB4xG5M+APXuuhOI1wvwseNPUwv3FmPFZUuKMQF7G6gmHZHQJYqV
	tdnI1YBbC3rpM5oYJxUkGGzLztGBcxIj9OAc5Wmzcsi6yO/u7iA1Hh0zkweSmGe+73F+OkRIXjL
	ExS5kSheIMrdwgiF5RvPWIb3ozxltrkO2gQ2GZQS5eqnnNVdHdoCmXtAs4+JRM75LDeUGfY3cPa
	OzCDYSrI80/g7/O4=
X-Received: by 2002:a05:6000:2885:b0:4ed:e0f1:11d1 with SMTP id ffacd0b85a97d-4ede0f126a7mr2680633f8f.56.1797600251706;
        Fri, 18 Dec 2026 05:24:11 -0800 (PST)
Received: from gentoo ([185.119.3.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb41f07ccdsm14894383f8f.3.2026.12.18.05.24.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:24:11 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 0/6] lib: PBL helpers, software mul/div and ARM runtime idiv patching
Date: Fri, 18 Dec 2026 16:24:01 +0300
Message-ID: <20261218132407.1828293-1-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_052413_819748_02086F18 
X-CRM114-Status: GOOD (  11.89  )
X-Spam-Score: 1.5 (+)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  A series of fixes found while building the ARM and openrisc
    defconfigs. The first three commits move the libgcc helpers into the PBL,
    so that the same code is available before relocation. The last three are
   about arithmetic that a 32-bit target has to provide itself: the [...] 
 
 Content analysis details:   (1.5 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:430 listed in]
                             [list.dnswl.org]
  3.3 RCVD_IN_SBL_CSS        RBL: Received via a relay in Spamhaus SBL-CSS
                             [185.119.3.191 listed in zen.spamhaus.org]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
 -0.0 DMARC_PASS             DMARC pass policy
X-BeenThere: barebox@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <barebox.lists.infradead.org>
List-Unsubscribe: <http://lists.infradead.org/mailman/options/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=unsubscribe>
List-Archive: <http://lists.infradead.org/pipermail/barebox/>
List-Post: <mailto:barebox@lists.infradead.org>
List-Help: <mailto:barebox-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=subscribe>
Sender: "barebox" <barebox-bounces@lists.infradead.org>
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: 74DF0205C52
X-Spamd-Result: default: False [-8.61 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	RECEIVED_SPAMHAUS_XBL(1.00)[185.119.3.191:received];
	RECEIVED_SPAMHAUS_CSS(1.00)[185.119.3.191:received];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MAILLIST(-0.20)[mailman];
	MIME_GOOD(-0.10)[text/plain];
	BAD_REP_POLICIES(0.10)[];
	HAS_LIST_UNSUB(-0.01)[];
	RCPT_COUNT_TWO(0.00)[2];
	RECEIVED_SPAMHAUS_PBL(0.00)[185.119.3.191:received];
	RCVD_COUNT_THREE(0.00)[4];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_LAST(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	ARC_NA(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	TO_DN_SOME(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	TAGGED_RCPT(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FORGED_SENDER_MAILLIST(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	R_SPF_ALLOW(0.00)[+mx:c];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	DMARC_POLICY_ALLOW(0.00)[gmail.com,none];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::430:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: r8xkp84d5oydgstt8tfty1utub98cg4x

A series of fixes found while building the ARM and openrisc defconfigs.

The first three commits move the libgcc helpers into the PBL, so that the
same code is available before relocation. The last three are about
arithmetic that a 32-bit target has to provide itself: the openrisc
soft multiply and divide, and an ARM runtime patch that replaces the
software division routines with the hardware instruction when the core
has one.

The ARM change is sent as an RFC because it rewrites the text segment at
runtime and I would like someone with the hardware to boot it first.


Alexander Shiyan (6):
  lib: build the shift and multiply helpers into the PBL
  lib: clz_ctz: fix __clzdi2() and __ctzdi2() for 32-bit builds
  ARM: build the 64-bit division helpers into the PBL
  lib: add software multiply and divide helpers
  openrisc: make the software multiply and divide helpers selectable
  ARM: implement runtime patching of division functions

 arch/arm/Kconfig          |  25 +++++++
 arch/arm/cpu/Makefile     |   1 +
 arch/arm/cpu/patch-idiv.c | 134 ++++++++++++++++++++++++++++++++++++++
 arch/arm/lib32/Makefile   |   2 +
 arch/openrisc/Kconfig     |  27 ++++++++
 arch/openrisc/Makefile    |  15 ++++-
 include/lib/libgcc.h      |  10 +++
 lib/Kconfig               |  15 +++++
 lib/Makefile              |  15 +++++
 lib/clz_ctz.c             |  30 ++-------
 lib/divmod.c              |  94 ++++++++++++++++++++++++++
 lib/mulsi3.c              |  24 +++++++
 12 files changed, 367 insertions(+), 25 deletions(-)
 create mode 100644 arch/arm/cpu/patch-idiv.c
 create mode 100644 lib/divmod.c
 create mode 100644 lib/mulsi3.c

-- 
2.56.1



