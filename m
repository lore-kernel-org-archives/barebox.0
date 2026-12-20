Delivery-date: Sun, 20 Dec 2026 20:33:31 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xfMex-00404z-2k
	for lore@lore.pengutronix.de;
	Sun, 20 Dec 2026 20:33:31 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 591D5205D0E
	for <lore@pengutronix.de>; Sun, 20 Dec 2026 20:33:31 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=qcEI8cjM;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=vMQEPZcf;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797795211; a=rsa-sha256;
	cv=none;
	b=JDQqEBb3hIIXk2VmD6epHau5527D6lCHSo+EFk/p1d6aI9jETUIEbNv8dNwbC9etXeEcvP
	e6Xsqv1Q42m3zt9mx1bvvt0iSHd7fdsuo/FdqGXGiJmaIRXyVIQa84pzMdEcYWGfo5vuvW
	5bck9cXlTN7wY8PJeNDfuvPyS3eL8fCxLcI3U9F8j845BxmTxFgZMxKBBbXTsEfxfZlDcg
	2OHH11dpayq5KF6StHeRhweCIUvwBse975nRmMRdMjqsCJT8zyaXBEk03ng7BxIaNW4jgA
	EjWXi8dmRouOtO9Qq+2aLulmjD6BOpuBIbg+YGO0I9u8ZcFua+jYv4Q8GBg2Lg==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=qcEI8cjM;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=vMQEPZcf;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797795211;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=/Xlcn2tsdVD1LfI/b1YoYqMn40bSufLAeHizHwpGiIM=;
	b=EjES2oNy+Y4wKC3V3jLJbrAKvTsza+3I86hGqkcjtrX8V/Kkz12UkeaD+vh4pY90vdwsRH
	1qxiod2pR29adANZyIz2dIR92YHW+Rnzk5zfAeuoe4ejAqEfasS5ZsWzELN8AFymQ8ITeY
	i6cZjxS7/1ST0YAk6pQA5VFGZbQxOVz/DkTTV6Z/deYqhbfyYuj/+MTl22+ziV3GVJL7DM
	CFPiW5poc/oH8vnE0thaEtYAjriF4A6XfKPqUQeF3GYvp9RzuMXRZpU1sK8VTh8QQmkdfc
	KzyIPTUwq4UUpNRh8li/amUZqTMJ/5k+GpEwSs1uJDgg/pxnjBsYtKQS3Qbrnw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/Xlcn2tsdVD1LfI/b1YoYqMn40bSufLAeHizHwpGiIM=; b=qcEI8cjM/0jzL7cFLB2zF2XRsl
	Kw1Ar/pCBe889xCAI7ZkOmSZk+83EK8Xc34cVFJf+SffiYQ3XaXH7doIimnP3IUsn9QXyPZtpwgJI
	kN0SIYoPtp2EEQbjzcOoB33JiKbMEPAsYeqxtOCmwA9U9TnxAKo+roefN4g8aiaBlWIoeqY9+oFrY
	Al9pkjaWIYe1IzL4dnzrHpIA4uTuyZDAE7xC95RUA1T/lPWrckHDiKN2iyAR9XkNd7LaThraiUw6Q
	QiJmzz4BrvuOZghqnxTJV2Ngv5lnQg3ILykcsV6TfLXd9w5SFjuiOMx9f4NW09swr4RA5kz1R8Wnm
	eX3lPKog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfMdj-00000006iy3-3yZr;
	Sun, 20 Dec 2026 19:32:15 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfMdh-00000006iwx-0lcs
	for barebox@lists.infradead.org;
	Sun, 20 Dec 2026 19:32:14 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so234445e9.3
        for <barebox@lists.infradead.org>; Sun, 20 Dec 2026 11:32:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795131; x=1798399931; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/Xlcn2tsdVD1LfI/b1YoYqMn40bSufLAeHizHwpGiIM=;
        b=vMQEPZcfrmOxZ8gImBmTngCxLA74dOm5VcnUqWQQaE16kllXSho9CtWqwQnNn8XoWC
         PlskJob3rzuPULWDO0L+BU5NulXnvUY3TQHO+HCqBDcKAp/XczZhX6VNR3A6HDA0kpWk
         6yOkVTK2OVstbldg58JR/MHoe/Ra747+DBGA5Px5dJGfEGSHu+GsQ+7OsSNlcx8bdib9
         IQo7Ay1dsgQel8ECqFXTFK3ZpPXlGay+ZPB8FneRuj6GQyhLCAdk/qbrH4+Sp7toli8k
         IMrAC1rXlJEYMMw6yZISfuP9lGAtpVA/dQrs9P8Fp4zK/T9cbIkVG+5Mg2SEJ/a1snz+
         4a6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795131; x=1798399931;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Xlcn2tsdVD1LfI/b1YoYqMn40bSufLAeHizHwpGiIM=;
        b=TetGG/yfZs+Ua31LTc50gjIV9ny9PsB9FTuIOe0k6iIzDaZBr0QydvDdHDbvzoNqgt
         /FM7Z4q+KYuYvmKGPgWl6VvJAQoIWwznlSme9ANGxsKH8QXKW87WTUeWw8LGtq5hAvL7
         k4FGhMIYJ6C/8Fj5uD2jo77TwHGUPP+tU06J9L6PWEeRpJuy7mj7zyWNtPUoaVonE6BG
         4z5qcd6HRgbB+Rro7ttHmMAi6ILWggdrpvbSc6QhH892aLLWMdSTQbgL3Teh2LL6Q7ds
         O2jJm65/z4GFOh1MrtvKmjVg2Ie4bUBzEHbRXwtmZMwgkMkHyr3xtjvrLWWXNPzOiUf1
         8u8Q==
X-Gm-Message-State: AB4q+uGk53QQJwCqcIkSKCxY9nrJNCORS6moGkR19B//8/MFR1PnpPjD
	JunSqOfvnpw4KSsNWrhObwqMB83pGGLP3drVn9mZPEUwAJcH0WwIUFhwhluwPXBe
X-Gm-Gg: AZFdTZeZ4JuwemRkyUhFZGrNstqMkomsH/SMSFOLLZdfA3uc0Vf1T+QSDt6R7BmJdID
	1nHQmkoXbRSY/C4Hr4Wrf6Ky9TR59AEVMnX/QGIsLBULDWvEsMNhv+O7w3sIVqx+gQmWlGGPOXq
	TSVxJ5O086OMle6uWBqpCc/HJyxQtg2XbAD21bR+7tsz3oQXpa1hGM/rv0ANuR+1lszDLReuDtf
	4pYfPJmwf6Cb3r5Ta0h2GXjHJCqvDKk6x1cXKni97h0CpBlFNS2L/9xVtRQyDBKNjHUSX9hcPDm
	zTVpLJLNfRbfLsbXuUYD4+/MgcpWWyhWoBnl/O1X0evZSYzf/pF2qdD9bOGVhWnUZyxrEY4kiZa
	ZXxMkSbu8u4oGlrV5QgcJv49yDrt9qZXwdCm+e61MHK82Hlz48hl0ijL+zTjKTjaOGUF9HsYjNo
	SD6Wd5QtvK9UygilgQRwX2fM60AGKeGgOo8ysxTXWJQofupkWEYN6XN6VSOzJA/6V+S+FDeficc
	qLPrKTXwXkja0Y/WnKTGTc/0NWCbgZOp2UivbEhOzdy4oXjSrSqLLOJFmZlyzLl0EFGgCOnuY0r
	5V3F81PO7MPKa+AvVqPZGmvU99CwvqRD3MjNAx2u2HYIrP6nCcg73Zfj9D2FjOb0wZjGVI/m3lX
	UtQrNftEZprfv
X-Received: by 2002:a05:600c:3ba4:b0:4bc:9068:fc57 with SMTP id 5b1f17b1804b1-4bdb2546b08mr84313735e9.14.1797795130611;
        Sun, 20 Dec 2026 11:32:10 -0800 (PST)
Received: from gentoo ([185.119.3.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm5793265e9.13.2026.12.20.11.32.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:32:08 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 0/4] RISC-V: fix the clang build and the MMU option
Date: Sun, 20 Dec 2026 22:32:00 +0300
Message-ID: <20261220193204.4120775-1-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_113213_235451_5725A964 
X-CRM114-Status: GOOD (  11.51  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The RISC-V boards do not build with clang. This series fixes
    that, and also fixes the MMU option, which could be enabled on machine mode
    boards that cannot use it. The first two patches replace the C statements
    inside the entry points marked __naked with assembly-only stubs that tail-call
    a normal C function, which is what ARM64 does. clang rejects the mixture,
    [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 SPF_PASS               SPF: sender matches SPF record
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:334 listed in]
                             [list.dnswl.org]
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
X-Rspamd-Queue-Id: 591D5205D0E
X-Spamd-Result: default: False [-11.38 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-2.97)[99.86%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	R_SPF_ALLOW(-0.20)[+mx:c];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MAILLIST(-0.20)[mailman];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	RCVD_COUNT_THREE(0.00)[4];
	RCPT_COUNT_TWO(0.00)[2];
	ARC_NA(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	TO_DN_SOME(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	MIME_TRACE(0.00)[0:+];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	FREEMAIL_FROM(0.00)[gmail.com];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	FORGED_SENDER_MAILLIST(0.00)[];
	RECEIVED_SPAMHAUS_PBL(0.00)[185.119.3.4:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	TAGGED_RCPT(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::334:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Stat-Signature: 8aaqi8m1u6s3jszg3atsn559foaqno95

The RISC-V boards do not build with clang. This series fixes that, and
also fixes the MMU option, which could be enabled on machine mode boards
that cannot use it.

The first two patches replace the C statements inside the entry points
marked __naked with assembly-only stubs that tail-call a normal C
function, which is what ARM64 does. clang rejects the mixture, gcc
accepts it, which is why it went unnoticed. The board code now runs with
a C prologue, so ENTRY_FUNCTION_WITHSTACK sets sp first; erizo starts
from ROM at power-on and has no stack to inherit.

The last two patches are Kconfig. config MMU is defined in both
arch/riscv/Kconfig and common/Kconfig, and the second prompt makes the
RISC-V dependencies ineffective, so erizo accepted CONFIG_MMU=y and
emitted a "csrw satp". The common prompt is now hidden on RISC-V.
ARCH_TEXT_BASE is unused because barebox relocates itself; removing it
outright makes Kconfig warn about TEXT_BASE, so the symbol gets a shared
default in common/Kconfig, which is the same pattern ARCH_LINUX_NAME
already uses.

All seven board configurations and all six defconfigs build with gcc and
with clang. Other architectures produce byte-identical configuration.

Alexander Shiyan (4):
  RISC-V: boot: make the entry point buildable with clang
  RISC-V: make ENTRY_FUNCTION buildable with clang
  RISC-V: make the MMU option a single, S-mode only symbol
  RISC-V: drop the unused ARCH_TEXT_BASE symbol

 arch/riscv/Kconfig                          |  5 +--
 arch/riscv/boards/allwinner-d1/lowlevel.c   |  2 +-
 arch/riscv/boards/beaglev/lowlevel.c        |  7 +++-
 arch/riscv/boards/erizo/lowlevel.c          |  7 +++-
 arch/riscv/boards/hifive/lowlevel.c         | 12 ++++--
 arch/riscv/boards/litex-linux/lowlevel.c    |  7 +++-
 arch/riscv/boot/entry.c                     | 20 ++++++++--
 arch/riscv/include/asm/barebox-riscv-head.h | 39 +++++++++++--------
 arch/riscv/include/asm/barebox-riscv.h      | 43 ++++++++++++++++-----
 common/Kconfig                              |  5 +++
 10 files changed, 101 insertions(+), 46 deletions(-)

-- 
2.56.1



