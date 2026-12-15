Delivery-date: Tue, 15 Dec 2026 15:18:05 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdTLx-002F2h-04
	for lore@lore.pengutronix.de;
	Tue, 15 Dec 2026 15:18:05 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 800D62021DB
	for <lore@pengutronix.de>; Tue, 15 Dec 2026 15:18:04 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="e/c9gDNs";
	dkim=pass header.d=gmail.com header.s=20260707 header.b=NaNZzfET;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797344284;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=nZHFcY5AsvYCELUkchJf3uBg+XsB3UbWs7ZaohDhJho=;
	b=VFtc3BB2kOiemnWm7Bw+M8vnm6bioIKXvsILUQmekV/ir5tDfxuLbsr5kg4Hv/rk+XEIaW
	6KnXSYhBaX6GPISkfIVbUIpxaUOr9YTmrYsPLymr08jxeps2/wtYOZ60Z/j22EHgVvhQrD
	K750unnqcZD7ulFsQyt7AKaZGfRQ0r6MT4VoUStpCJhbQKQ6DVTRW/0KLLQA+D5WtcQ+Oh
	eaea3ke9FM2dZiVgsV+NUZt/mDRZQXrIevhBtcOpMQcj2DpilehAoDaipj79Xjz7Jl9PLd
	E2bXh8mcvV1yWDZNx6gVsKn6cYW8ojw7D5X4Fg7nBUIeznxlqppmOwmB2JB7mA==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="e/c9gDNs";
	dkim=pass header.d=gmail.com header.s=20260707 header.b=NaNZzfET;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797344284; a=rsa-sha256;
	cv=none;
	b=XsIkZ3tG3px9pG8JfHDiMwXRj1qv/+mNTOviEetqm8Xt3ENsu3OjQLaFGO+K5998S1lpgL
	Ufk13TvnO7t/YhLwbVNuVnAzC+cQwNWTXMTwpXXiThbA0T4Ypyf8AR2cDAEIKJJKAxvktx
	lHAEs5nWDxNBRV0wtuW08ndgMGD0eItZk+kiZ4OcIpo2+/9emPQkG4W6oModdeoNuglwV6
	BYQxOFYTYtKoGff1YZklcG1hT6zGrcWvdCHS2cwKrjr0ghQAHmtZForqJxjjKmRBLLTj2W
	Qv7qm4Pb0hnCfKW+7KH7AuQ2FfCnISgSi2v9nrYBTd0zhnvxfNzec2icJmop8w==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nZHFcY5AsvYCELUkchJf3uBg+XsB3UbWs7ZaohDhJho=; b=e/c9gDNswEGHI7
	9yW8R/+hpmqjY/zkcCLc+lB6vnU9mMW74qYZUZu8knkYRKYrE4WBleaENCA8ZKNX7Q5CKX+mJrys9
	rG8N8/AWIZ7Rie5lnPNteDf6YIQABSjd1mvaH5f+YNTihLkTBSbO4NOVxI3NYUrh3NhiZuMU762cC
	4u5+xkYFVmIA+yBNccj+vogh6p6b1XzGZaCaPyIuZMD1Mum1euTuy1vBJ8MrCMOmYPTS198KKZMdL
	D6e0sO7G69ZU0mG7OK8lwsNUYuzTCU/B8t+u+8rjxV/d6r1erJ4JJs8yQUrGQ9TmWe76ZCbdvnU8J
	c8ab5G18YLKmnRn5yroQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTFC-0000000AmyP-1TvR;
	Tue, 15 Dec 2026 14:11:07 +0000
Received: from mail-lj1-x236.google.com ([2a00:1450:4864:20::236])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTF2-0000000AmrU-0pTB
	for barebox@lists.infradead.org;
	Tue, 15 Dec 2026 14:10:58 +0000
Received: by mail-lj1-x236.google.com with SMTP id 38308e7fff4ca-3b01cbdd3c5so7804101fa.2
        for <barebox@lists.infradead.org>; Tue, 15 Dec 2026 06:10:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343854; x=1797948654; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nZHFcY5AsvYCELUkchJf3uBg+XsB3UbWs7ZaohDhJho=;
        b=NaNZzfEToIehzQX31aWKLrKefzb6s1kJyqPsJksvTDy6ZdGCz8Aa0AdAktgVf5ppzh
         xn1iQihnZ1GoKJFv+/payRnbryzKQg/fgDV+RI084whiZTuyy0+x/CIp+RmuWWfvdGYS
         pybwPtsbeqiDE6qpHUUXI/Ney6sxlylR4Oug5IOl2LYhCy6XzWzxiRJ9xmRBT9TJtq9r
         Iuk/B557HWmQHijYi2dToGeL1QUF41FUvAwlRzX6UBj/MhhJipw/F5GkartNdiQMq3Id
         O2UWUC5R1WoAzu9iIUEkfB1DqOArtYzxDyZnAfDSs5QjGS/6i/Ym18jaE3ZrQYSnIUmI
         wAJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343854; x=1797948654;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nZHFcY5AsvYCELUkchJf3uBg+XsB3UbWs7ZaohDhJho=;
        b=GpDSoOJgTISkAn6viK+MuFr4lfLe5xYIdUhOYs+0DkyThK7KMNIBjQjW8+8GHPd6yY
         +j0mTsoCbyu8y9NmleO0Yy0ocH9E03gHsXIK01WB/9tDbS6SUM8jSJHtPoNtvWrp8O5h
         GpX8TQD0jYO9SJTGEDL3/Wg3qIZ3JBnR3kTm/wQucgvT8JCblwlYURbyC6JEbdnhSioX
         nPvyEqCzu3Ae4Y4y5O3/2VJ9GWs2t2b4eq34ZDVZOWtldxLmOLZClNGTHXqMIHUIgceX
         w9lxaSddTebWLSfP6TKGCUfbJp1gHLdRFPnckDoENwYlTnog84+Ym5a7FdAvr1HqbD26
         6iXQ==
X-Gm-Message-State: AB4q+uEY+AvBGhTrxuAohJB6aywnVVeay9UWn70fK/h+AxccYf/CfdrT
	R8nqtfL/cYojbRmhJNQrCZEMTlVNUSYWan9/5z/IcHvOSef4RSgJNZYLzoAMoKX0
X-Gm-Gg: AZFdTZds8lzKDz1XWxquJs7ksEp98MivyX+5owm13wxa2AlVATti/vcXz3wTC3oQXno
	CTvJP5WAlewBOFm+43FpDE0lueIkP3JVwHGrinopscC9NmhkaipZibAvjGYruP3SgqzdrwIL4iy
	nnoYmX2Zwqk4P1VbFG8QDjTnhrUfvFiLMU7ZuWbyOdKPmpsBbYlOmiorhztdeJoOBHqqxRDSY/Y
	PfZa6pXyk44KjJAtceuywXUbnbSNOMOmUjlVTDylW6FxsdML4rjBjkZQft9iPiC1NVDF2ikUNLd
	WvpNKXqHjZ2M+t0++3mC96sRnL2QUJrTKlywvmhJcO61QgtcVSI52rNCCkdvslFRlmOlxOj9zIM
	Vn/IW3zsopmvJgn9Jn/iOp9JvXZBUR5liEN4zEbjqgu2zvRgIXRqFwwfmss/fnCxntYHP12Yw6V
	A1n28NqpopbqULx7YdNbofDWirqXo3jEFkzaHnVAuWiYL35dOG1mZ2ypaNaQfqeG/r44YmfRoxF
	UlcT1iUJ2XsgI0VK5RoRjFS9V2EsQGq+drQMSQhUUYR/MwLQSNKxvpEBIIdfu1W0IwyasHss6Sv
	Sem967ZXDZ+FLaKyDU9vN7u6Xash+Pm80ofvzsMwRFWatAUS0fPSRCs5ganM3BYTVtHFbYP3SH/
	P4ytXlJjh39MLCu0=
X-Received: by 2002:a2e:8a91:0:b0:3ae:25c8:dc84 with SMTP id 38308e7fff4ca-3b4c7e3d265mr16661191fa.15.1797343853755;
        Tue, 15 Dec 2026 06:10:53 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b8d9d7db71sm4601801fa.9.2026.12.15.06.10.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:10:53 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 11/17] ARM: pxa: delete the unused mach/pxa/regs-intc.h and regs-ost.h
Date: Tue, 15 Dec 2026 17:10:30 +0300
Message-ID: <20261215141036.2225194-12-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215141036.2225194-1-eagle.alexander923@gmail.com>
References: <20261215141036.2225194-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_061056_302874_5F8F14B9 
X-CRM114-Status: UNSURE (   9.28  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.8 (/)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The headers only provide the register definitions of the PXA
    interrupt controller and of the OS timer block. No file in the tree includes
    either of them: nothing touches the interrupt controller regis [...] 
 
 Content analysis details:   (-0.8 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:236 listed in]
                             [list.dnswl.org]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  1.0 FORGED_GMAIL_RCVD      'From' gmail.com does not match 'Received' headers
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
X-Rspamd-Queue-Id: 800D62021DB
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	R_SPF_ALLOW(-0.20)[+mx:c];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RCVD_COUNT_THREE(0.00)[4];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	TO_DN_SOME(0.00)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::236:received];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
	MID_RHS_MATCH_FROM(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FREEMAIL_CC(0.00)[gmail.com];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	TAGGED_RCPT(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: u7cbz3cbhfaiggcsadndpkusitwnc7w5

The headers only provide the register definitions of the PXA interrupt
controller and of the OS timer block. No file in the tree includes either
of them: nothing touches the interrupt controller registers, and the users
of the OS timer registers (the clocksource/watchdog driver, the mach-pxa
reset code and the Raumfeld lowlevel code) define the few constants they
need locally.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 include/mach/pxa/regs-intc.h | 36 ------------------------------------
 include/mach/pxa/regs-ost.h  | 36 ------------------------------------
 2 files changed, 72 deletions(-)
 delete mode 100644 include/mach/pxa/regs-intc.h
 delete mode 100644 include/mach/pxa/regs-ost.h

diff --git a/include/mach/pxa/regs-intc.h b/include/mach/pxa/regs-intc.h
deleted file mode 100644
index b247feada4..0000000000
--- a/include/mach/pxa/regs-intc.h
+++ /dev/null
@@ -1,36 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0-only */
-
-#ifndef __ASM_MACH_REGS_INTC_H
-#define __ASM_MACH_REGS_INTC_H
-
-#include <mach/pxa/hardware.h>
-
-/*
- * Interrupt Controller
- */
-
-#define ICIP		__REG(0x40D00000)  /* Interrupt Controller IRQ Pending Register */
-#define ICMR		__REG(0x40D00004)  /* Interrupt Controller Mask Register */
-#define ICLR		__REG(0x40D00008)  /* Interrupt Controller Level Register */
-#define ICFP		__REG(0x40D0000C)  /* Interrupt Controller FIQ Pending Register */
-#define ICPR		__REG(0x40D00010)  /* Interrupt Controller Pending Register */
-#define ICCR		__REG(0x40D00014)  /* Interrupt Controller Control Register */
-#define ICHP		__REG(0x40D00018)  /* Interrupt Controller Highest Priority Register */
-
-#define ICIP2		__REG(0x40D0009C)  /* Interrupt Controller IRQ Pending Register 2 */
-#define ICMR2		__REG(0x40D000A0)  /* Interrupt Controller Mask Register 2 */
-#define ICLR2		__REG(0x40D000A4)  /* Interrupt Controller Level Register 2 */
-#define ICFP2		__REG(0x40D000A8)  /* Interrupt Controller FIQ Pending Register 2 */
-#define ICPR2		__REG(0x40D000AC)  /* Interrupt Controller Pending Register 2 */
-
-#define ICIP3		__REG(0x40D00130)  /* Interrupt Controller IRQ Pending Register 3 */
-#define ICMR3		__REG(0x40D00134)  /* Interrupt Controller Mask Register 3 */
-#define ICLR3		__REG(0x40D00138)  /* Interrupt Controller Level Register 3 */
-#define ICFP3		__REG(0x40D0013C)  /* Interrupt Controller FIQ Pending Register 3 */
-#define ICPR3		__REG(0x40D00140)  /* Interrupt Controller Pending Register 3 */
-
-#define IPR(x)		__REG(0x40D0001C + (x < 32 ? (x << 2)		\
-				: (x < 64 ? (0x94 + ((x - 32) << 2))	\
-				: (0x128 + ((x - 64) << 2)))))
-
-#endif /* __ASM_MACH_REGS_INTC_H */
diff --git a/include/mach/pxa/regs-ost.h b/include/mach/pxa/regs-ost.h
deleted file mode 100644
index 6a81c92548..0000000000
--- a/include/mach/pxa/regs-ost.h
+++ /dev/null
@@ -1,36 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0-only */
-
-#ifndef __ASM_MACH_REGS_OST_H
-#define __ASM_MACH_REGS_OST_H
-
-#include <mach/pxa/hardware.h>
-
-/*
- * OS Timer & Match Registers
- */
-
-#define OSMR0		__REG(0x40A00000)  /* */
-#define OSMR1		__REG(0x40A00004)  /* */
-#define OSMR2		__REG(0x40A00008)  /* */
-#define OSMR3		__REG(0x40A0000C)  /* */
-#define OSMR4		__REG(0x40A00080)  /* */
-#define OSCR		__REG(0x40A00010)  /* OS Timer Counter Register */
-#define OSCR4		__REG(0x40A00040)  /* OS Timer Counter Register */
-#define OMCR4		__REG(0x40A000C0)  /* */
-#define OSSR		__REG(0x40A00014)  /* OS Timer Status Register */
-#define OWER		__REG(0x40A00018)  /* OS Timer Watchdog Enable Register */
-#define OIER		__REG(0x40A0001C)  /* OS Timer Interrupt Enable Register */
-
-#define OSSR_M3		(1 << 3)	/* Match status channel 3 */
-#define OSSR_M2		(1 << 2)	/* Match status channel 2 */
-#define OSSR_M1		(1 << 1)	/* Match status channel 1 */
-#define OSSR_M0		(1 << 0)	/* Match status channel 0 */
-
-#define OWER_WME	(1 << 0)	/* Watchdog Match Enable */
-
-#define OIER_E3		(1 << 3)	/* Interrupt enable channel 3 */
-#define OIER_E2		(1 << 2)	/* Interrupt enable channel 2 */
-#define OIER_E1		(1 << 1)	/* Interrupt enable channel 1 */
-#define OIER_E0		(1 << 0)	/* Interrupt enable channel 0 */
-
-#endif /* __ASM_MACH_REGS_OST_H */


