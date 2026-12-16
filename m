Delivery-date: Wed, 16 Dec 2026 11:57:52 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdmhk-002XDu-2U
	for lore@lore.pengutronix.de;
	Wed, 16 Dec 2026 11:57:52 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 42327200B66
	for <lore@pengutronix.de>; Wed, 16 Dec 2026 11:57:52 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=EKYnLCpS;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=X4jTCsez;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797418672;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=KhycpOPEI+2essWKIy6dMFQVHpd5zUfFhCN3TUB96Hw=;
	b=eDYEdu43Mf5NRWuOLnag9d8byKAESLaRc5Gbkr7nNb22o/HMUUS2mXtLFfy5hI5KHGEdbq
	92AwCRsPyzhQQbEYxm5QQiNMHU2PtREirceLbokKzn4513yPVqAlpfxM8191d2Q01qlMr9
	BwVcCzCA75C3k+STesm3LZsyS3vrhItQRZUkwT9SexYS4IEhuHCf/s3nEY1pX3/Fmkbsda
	ivyKY5wEbWGbah+hcFC3MeRwIcd3JV6ZOae7ZwtyZ8hwQ3a2oRlLSuava6mBW+aWNSwtO7
	zL9e2C9uZVdYiVkztNGI5T84sL3kRc8zPPBUxgp2DHGThC7burniOHo8Fouo2Q==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=EKYnLCpS;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=X4jTCsez;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797418672; a=rsa-sha256;
	cv=none;
	b=XkFVXXmxEffpGxwvSVUP3KmXPX9TF2u86WK788z3J79PsEErNhfKd+/5bP1drVY4+4pMTV
	O6QZxs3WcFME+GdLFROKBcGn0oxZ22drp937+fCtiNzY6KBYcgJm+umV6DGPSqOGFDWiPk
	O2JoS1rsTPfFX67RT5IgJQzneuRowuHH33SEC9O8riTldkHozvn4C2No7QO5DMeawNo0o5
	Moh0hSuxayBbtVojIljSCyWItIXO8tWkDgG9DpHaA1tIH1VjS9ZYqh+OndS1tdG7q1QHj8
	Zl2n/8KDtLnkpPY+vABJSdoAMGAAuNHSPqnXQeOxWFZFsPyoJKXNzGJXttrH8Q==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=KhycpOPEI+2essWKIy6dMFQVHpd5zUfFhCN3TUB96Hw=; b=EKYnLCpSH8awGjK6joeLF1yvTo
	deeL6jmIApcxb2A6yFs2Lu3HelJz9HXuRtR1i3P8RYq5TGmzPoR9s23Z53B7EzxR9lPhjIqJY5Kfr
	Mskx9suHG1S9Fq6SEIP0Oty2ATJEUfLrZgObU4Ad+mw11jvhO49FxR8TDD/3ZowGwJ/6m4NiCN1DI
	AO/qVb7OvN6UwxnmBXIJnUTpemks60lZJdRijWAT87qAx3FKZwlNtfTduqXXFeTLR56hH277MDGdu
	YBY5DKew1i3PgQfatIZLMasOdfpvMF8NndwbgYVzxwKZrNaOkdReAmGLycvcIqiKEPIaqJhBNSCG/
	X2UMeqfw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmgX-0000000DTmS-3DSD;
	Wed, 16 Dec 2026 10:56:37 +0000
Received: from mail-lj1-x230.google.com ([2a00:1450:4864:20::230])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmgU-0000000DTkm-2lxa
	for barebox@lists.infradead.org;
	Wed, 16 Dec 2026 10:56:36 +0000
Received: by mail-lj1-x230.google.com with SMTP id 38308e7fff4ca-3b4f6cc712fso16555081fa.0
        for <barebox@lists.infradead.org>; Wed, 16 Dec 2026 02:56:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797418592; x=1798023392; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KhycpOPEI+2essWKIy6dMFQVHpd5zUfFhCN3TUB96Hw=;
        b=X4jTCsezzYYEqk/q11x/o0tgWHegNhwtsXnd8cehA5pQta4zw3XipBrR5qq2xJXw3D
         OHMQefXk7DvDC0U8ViMokg1u7vxEGq04HPvAgfWSatmNKUQfsSX62c0EFd90BbRS9ozS
         /r7PMR9tym2p1avohM+9YN2TCjIlBwOdaBAgPQQMXJgwk0c2IDIUfdC5G7wesGk7gCBs
         LKd6QcWcZ7TsIBuqaxW1a7Cl4fYe+ikjX3HbcDD/Gnb69vmXelx5kxQ3eb+3KcvXy6qi
         rnmL6zXblx34wZcZ6HpqslLDqcsyhlRfpIA7beZUVsIN/n28s4EH2jgTuWpAe6VSVoPo
         OIJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418592; x=1798023392;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KhycpOPEI+2essWKIy6dMFQVHpd5zUfFhCN3TUB96Hw=;
        b=izD9FMbrSGtElaswwNM8m7xNkKxxbaz8WVvzskXNwn2HTO9Tzl+scOacTutl8E06d3
         QXzT+QpS0a+M6sd79FQX9Pc3+ja+WUZstdbfjAoUISZjCqn1v0l2cJWr9pDcuBycKL7g
         O1YJiNF1lpijVyUYPVz/owN9pX26P1mg4PTn0w14btXayTeyDpJrZBPUcdE9WaYgmwbc
         quwteOgPzL2GM+c/Zfz4xMuCzkpl4mMiTPpvbXnRTZgxg0EbarK+KbeIqzumMWbZRoPI
         l4PR0NfZ67NE2FUUoUh54aqjP5vC5CtNuVxaRHbEKRM9ovCB/ORzpA63aikts1bvYHOd
         C9hw==
X-Gm-Message-State: AB4q+uFZZY4lFLU3kQ4R2VSKzMz7zpGnNc+PBbmN0931JgwQdqjax05B
	WoWZaDaZhQtuyqDb8fnSyZyVEoCID71jvzcMfJb6YjBWR4QpUzIkqNgC9lpnLCNa
X-Gm-Gg: AZFdTZclXKBQpGSDQNJvayEdZyA/Q6sY+wofjZTv4GuCJgwaIuglLIrhiawoQAygNJY
	+LjAcVwqhvL+G3xSr3CS1uofbWbQ+wn8b6c5lZ9yZfSXv6fjT2N0Wg2UfxBvVansj0x0sJWePhT
	3KvLYtTBaB500VLQT4Epmcw9SSf2HT+U9Apfo6sRTC9D/BmldUEmgoGOAhfH+hqct/360cu+92o
	kMTzMl2Q4BaUeSQCLhLOBuUq46Nd+OeN1EjmlWbIy+63vB4bkcEB39oa6KyQX145piA2SNdMdsj
	11ps1EPudWeak5HQKBm38Scb1D0P5dqzTUqf4zuehYjSmG5AU0rWxPqgAt1oJMgXnlrWPuTmzs8
	B7jCrAVx5stHndjdmM4DVoXcYy2P4WiGKul4Xzi7ND5SY2VCna7ISCLKqag0Ayf6QU5TSxNyZXm
	4TFr+amQpWL++yOPPWAn8IMyRKrjJuVcwiRaA1q3vfHEmzIp5ruOUfEky5mwtoQ2EfDJx/AdELu
	vDK7/VOrX++OvJmc1rtMAoa/fzDsBYJCnb9W5tJ+Uc22RTsr2lqtYb1sRehji0CdMo5Iomhe9jb
	oQPRXftV1MsWyGRo7EhBjkOH2WQ/VsNzK+g7yRxzMqFQT2yIZoTIjw16BE8+evS3FDzXtmUlM3i
	4YqaZGv0B05VWJg4=
X-Received: by 2002:a05:6512:3b24:b0:5c5:5430:be46 with SMTP id 2adb3069b0e04-5c55430bfa5mr95876e87.37.1797418592142;
        Wed, 16 Dec 2026 02:56:32 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040bc67sm1149632e87.50.2026.12.16.02.56.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:56:31 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH v2 0/3] of: drop BUILTIN_DTB and build the device trees from one place
Date: Wed, 16 Dec 2026 13:56:21 +0300
Message-ID: <20261216105624.117518-1-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_025635_121911_CC4EEA1F 
X-CRM114-Status: GOOD (  11.59  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  v2 after Ahmad's review: instead of moving BUILTIN_DTB into
    common code, the symbols are removed. BUILTIN_DTB_NAME is the only place
   where a Kconfig string becomes a build target, and the blob is not only passed
    to the kernel: barebox uses it as its own tree in arch/mips/boot/dtb.c and
    arch/openri [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:230 listed in]
                             [list.dnswl.org]
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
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
X-Rspamd-Queue-Id: 42327200B66
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-11.39 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-2.98)[99.90%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	R_MISSING_CHARSET(0.50)[];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	RCPT_COUNT_TWO(0.00)[2];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::230:received];
	RCVD_COUNT_THREE(0.00)[4];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	TAGGED_RCPT(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_TLS_LAST(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FREEMAIL_CC(0.00)[gmail.com];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: ni67wdf9mge6b7r5ycbqzkujny9k59ex

v2 after Ahmad's review: instead of moving BUILTIN_DTB into common code,
the symbols are removed.

BUILTIN_DTB_NAME is the only place where a Kconfig string becomes a build
target, and the blob is not only passed to the kernel: barebox uses it as
its own tree in arch/mips/boot/dtb.c and arch/openrisc/lib/dtb.c. Naming
the blob after the board that needs it gives the same result without the
string. The three configurations that used the symbol support one board
each, so nothing is lost.

1/3 and 2/3 remove repetition around the fallback device tree and the dts
directory and stand on their own.

Tested with mips gxemul-malta, loongson-ls1b and qemu-malta, openrisc
generic, arm64 rockchip_v8 with and without EFI_PAYLOAD, arm multi_v7,
riscv virt32, x86 efi, sandbox and powerpc pcm030. The built-in blob is
present in every image that had one, and .text is byte-identical to the
base on arm64 and openrisc.

Alexander Shiyan (3):
  kbuild: add the fallback device tree from one place
  kbuild: build the dts directory from one place
  of: drop BUILTIN_DTB and BUILTIN_DTB_NAME

 Kbuild                                    |  1 +
 arch/arm/Kbuild                           |  1 -
 arch/arm/dts/Makefile                     |  4 ----
 arch/mips/Kbuild                          |  1 -
 arch/mips/Kconfig                         |  8 --------
 arch/mips/configs/gxemul-malta_defconfig  |  2 --
 arch/mips/configs/loongson-ls1b_defconfig |  2 --
 arch/mips/dts/Makefile                    |  3 ++-
 arch/openrisc/Kbuild                      |  1 -
 arch/openrisc/Kconfig                     |  8 --------
 arch/openrisc/configs/generic_defconfig   |  2 --
 arch/openrisc/dts/Makefile                |  2 +-
 arch/openrisc/lib/Makefile                |  2 +-
 arch/riscv/Kbuild                         |  1 -
 arch/riscv/dts/Makefile                   |  4 ----
 arch/sandbox/Kbuild                       |  1 -
 arch/x86/Kbuild                           |  1 -
 arch/x86/dts/Makefile                     |  2 --
 scripts/Makefile.build                    | 13 +++++++++++++
 19 files changed, 18 insertions(+), 41 deletions(-)

-- 
2.56.1



