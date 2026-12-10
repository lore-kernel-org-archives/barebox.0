Delivery-date: Thu, 10 Dec 2026 18:13:32 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xbhi0-000am3-07
	for lore@lore.pengutronix.de;
	Thu, 10 Dec 2026 18:13:32 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 6CA672021CD
	for <lore@pengutronix.de>; Thu, 10 Dec 2026 18:13:27 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=NnMFPq8B;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="h1b/+Ct3";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796922807;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=AmPvK3PiKcRAZmkA++cqzAxjUpp8MJEbBzn12KZ1nis=;
	b=ZqbaekjWOdQv8VxndXQ4FmBl9gA0qGtH47bAdqvzP6E95rEkHZhdMJyCBGr6/ic52xwdMs
	1PhphJP2376Y9wXCfH7R/v7YS9lFzj/Nqwr3EpSmdvKaQpVd9ljNzGif4b+SVYKAt3T3As
	+PzAvM6GAqwXpplPqfjhgYkVf5d8N8K6zLDWbZZ7Uf5OsfH0IopmliF9CVZLf7mZZJ9Yvr
	YnVNc7ePVPKeh0acs7XN6RFx4hmSHNEWkGO8ps8j6onOf34yCyJhkcL/USONzGjPTu+Vec
	76Ds0r6jA1lmLBDB2uHBHW0HKW2NLzJ2QGALwmyuAe/c6J4dotW5UoBUtr2doA==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=NnMFPq8B;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="h1b/+Ct3";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796922807; a=rsa-sha256;
	cv=none;
	b=fjP1liBllAOl+/n5xTEaM8Dw9zxDfR5+7ENB3zMF8FVmnSG2a5dhbdc/IcsHYB4fTeynkI
	wqF8OSBh4yZxDuRRhzSCEt67unLaasRJUh2hATXFg3V1ATtbW4czs4Z+daXM2CYgrF4BiA
	Wff4WQ87ZHvW5GmTRovECV28bPOlBVbZXhBkbEzIMtvnz2aW224h2QLG8Pydkvyz+qA5xm
	nCixw9I0bLzlf6q2uWSAfS/4D+BrTRbj9leKv1iDBlOfSC6PxFU9K03V3UBedCLCEAYvKj
	Nu7XeCMyQ8GPL/xz4RL43+ipBJ2W2SRywPhEwbEGoFxca4SVpEjFuQTC1E7Qnw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=AmPvK3PiKcRAZmkA++cqzAxjUpp8MJEbBzn12KZ1nis=; b=NnMFPq8BY4CX901aD/5VFjlH4g
	ItrkwadNdgaTTzOGnrtqB/kFTyxWP1OnuWkj+4B9nFSIu1R5jtYQItBoQ8AO/jeqcvRVMfy0EV0Nh
	u1Pqf3wuOLXlxxfdwoDOV38ezTdmvYIn8chXZt6pTaPMV6dTae6h32sqac83iOCYnB0WmxMuBEK1f
	gY6uU/OZLo+IrzQg8yO0jZ+3UD45X/hhTSbvvZNcUUCGLlTEbMlFX6gxrtA1T6HjHRp5ha/x80miY
	yJw3geXt1oUnZ0sAxj0NYorn6HWfB/mQtVjg8FVbo+gVl37XMlkLAdKvjM4iXNdJ0ECMflHAl7O62
	+QBqcHiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhgg-0000000G60Y-3dQU;
	Thu, 10 Dec 2026 17:12:10 +0000
Received: from mail-lf1-x131.google.com ([2a00:1450:4864:20::131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhge-0000000G5yy-0vkq
	for barebox@lists.infradead.org;
	Thu, 10 Dec 2026 17:12:09 +0000
Received: by mail-lf1-x131.google.com with SMTP id 2adb3069b0e04-5c3a13bd8d7so2065693e87.0
        for <barebox@lists.infradead.org>; Thu, 10 Dec 2026 09:12:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796922725; x=1797527525; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AmPvK3PiKcRAZmkA++cqzAxjUpp8MJEbBzn12KZ1nis=;
        b=h1b/+Ct3Mp9TQH7dF74yoBzR19bEe4SyxeeWgIv3sBjshd8fVEAvbaWlUHHiQlAXU8
         bvl+QwKr+F7AF8rlaqruo99b6Tbs9EF6dHiFB4l8aFN/lVnc5ZnqEb74I/FOtf7/MdN1
         QQ7r0cvVql4GXgrb4phq5/U3rwtp1ji47SRohVOsTVYdacYuW96iHzAD6/dE54gGkQdr
         wniKs19tHQyt2tBH49h6E6XdjElE/ZKWUX36zlOqec3Xqyh8Pu6yiODd5q5RgkWfnPAx
         dyhOYhISNlUjbFY3nT2zLqlwskmXTljghZNS2p4obkOw/9+WhnzpfQzqkdO/6Og+MOjH
         bWPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922726; x=1797527526;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AmPvK3PiKcRAZmkA++cqzAxjUpp8MJEbBzn12KZ1nis=;
        b=C7sNxfVmDM41e38owQC0pMLkaY2YuDPoYIQMOA9vHxEm7HeCeyTRIex8Ji0WlFJAZP
         J+yN4e8bxcyr3pyVlvhO8g6VIJ1v31nFak5b91HSwcJW6YYFt6CVZJC99VW20jFH5zTl
         ZMrpVyFy8TRj1wrXOeKB89yNAIsbx2IaXLJaRUB4GecIevpKkW7njOM0RXKpsMN2nsGe
         McjcMWAOU6qJbgqLwQvbS8/yYFP8utRvAdjBdlzua9b611L0Lc7zbXo4mNgYuM5Dmijm
         2CP858CTNuD8O9mz1pLyU4JbhY3XR/Tk5sHJz252k6QwzILoHWr4mI++sw5uZbTXJoKo
         oPhw==
X-Gm-Message-State: AB4q+uHm8gTwY25vAqTC4GKthNL/lzZIsMiqPoGy5A0V48fN0ARKI3l2
	Jl5v1V/E1KbDDfRa844jPJLMYig4YLWVgI6TnIbxDEgui8ueda3zYPjbKNeH8U46
X-Gm-Gg: AZFdTZe9wPWyi8Z9zrIh9czbr4GxauMzLPyfTNmI4bzwD+iUEkUErDVLD4ZDDzQ89x3
	WPaqYbhVfOWOPGxIaBEbvdHIq6EGL1D0A8rIEFGAfV0L1cFAcDyIvLuDHlm9I6FnYdmQvhfSbpP
	oZmr++XJnCVTU0muJemMm2T9XlzNttABhv6vDeJf5Bx93m1l+7pDK7n8oY36gViuJMig+r5IxNl
	fDdrjU9a9NwL9IjfBc4eX1rdMeZkT3tGcTlujB/TRNNvMvbAffWyNyOCRJQLKIpQj/zGK93bI1h
	fn1p0Fr3Lm3R9/eZTKT4NP23NZ1HDygRTRrpv7gGAbhp5s0lSxulbREfRRXWCa8AsIypxXrnVXu
	WTIckVbLedufKzpFGhI/RRPU7Ar0an37rA9VFyofwXmWluFIUzsovBCGHc2fWbxhCEwsiWt5Ls3
	e4ireIDojSVYJNt/EG4VQDbLV+q8gVrJSBHpjJ6oUc3lse12bj5/XAAQs055V6YIOXbHA1eipPK
	p/cia2JO1HItB2zZ/oUKE27v8SKk4qa+5QBlmEHxRAE9wP29n1FXvgmNT08THoUnwG4y5L5nOT0
	BNQokNoPWqx9WtEJyQVwpqBA47uYdPrI+g==
X-Received: by 2002:a05:6512:1112:b0:5c3:3776:a345 with SMTP id 2adb3069b0e04-5c3b4cb9b28mr1984254e87.61.1796922725244;
        Thu, 10 Dec 2026 09:12:05 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b2931dcd84sm234571fa.35.2026.12.10.09.12.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:12:04 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 00/10] ARM: fold CLPS711X into a multi-arch build
Date: Thu, 10 Dec 2026 20:11:47 +0300
Message-ID: <20261210171157.1073216-1-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_091208_287276_0D0A180F 
X-CRM114-Status: GOOD (  14.59  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  CLPS711X is currently confined to its own defconfig and its
    own choice entry in arch/arm/Kconfig, so the Cirrus Logic boards cannot be
    part of a multi-arch build even though they only need CPU_32v4T. [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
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
                             [2a00:1450:4864:20:0:0:0:131 listed in]
                             [list.dnswl.org]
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
X-Rspamd-Queue-Id: 6CA672021CD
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
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	TO_DN_SOME(0.00)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::131:received];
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
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: e3aqke6889csz18szca117a5kt88xd9r

CLPS711X is currently confined to its own defconfig and its own choice
entry in arch/arm/Kconfig, so the Cirrus Logic boards cannot be part of a
multi-arch build even though they only need CPU_32v4T. The Synertronixx
scb9328 board sits in the opposite corner: it is an ARMv4T board, but it
is built by multi_v5_v6_defconfig, which is where it ended up when
imx_defconfig was folded into that config.

The series moves CLPS711X out of the choice, turns clps711x_defconfig
into a proper ARMv4T multi-image config together with the scb9328, and
drops the scb9328 from the ARMv5/ARMv6 config. While at it, the bus
driver is converted to core_platform_driver(), the CLEP7212 NOR flash is
mapped through the generic virtual-reg property instead of the board
local remapping code, the dead edb9xxx board pages are removed, the
CLEP7212 default environment is trimmed down to what is actually board
specific, the CLEP7212 gets a board page of its own, its stale
mtdparts-nor init script is dropped in favour of the device tree
partitions, and a wrong SDRAM size in the lowlevel comment is corrected.

All ten patches are independent enough to be picked up separately.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---

Alexander Shiyan (10):
  ARM: clps711x: register the bus driver with core_platform_driver()
  ARM: clps711x: map the CLEP7212 NOR flash with virtual-reg
  ARM: Kconfig: allow CLPS711X together with ARCH_MULTIARCH
  ARM: configs: turn clps711x_defconfig into multi_v4_defconfig
  ARM: configs: drop the scb9328 board from multi_v5_v6_defconfig
  Documentation: remove the edb9xxx board pages
  ARM: clep7212: drop the mtdparts-nor init script
  ARM: clep7212: drop the board specific timeout and debug bootarg
  Documentation: add board page for the Cirrus Logic CLEP7212
  ARM: clps711x: fix the SDRAM size in the lowlevel comment

 Documentation/boards/cirrus-logic.rst         |  8 --
 Documentation/boards/clep7212.rst             | 54 +++++++++++++
 .../boards/edb9xxx/cirrus_logic_edb9301.rst   | 10 ---
 .../boards/edb9xxx/cirrus_logic_edb9302.rst   | 10 ---
 .../boards/edb9xxx/cirrus_logic_edb9302a.rst  | 10 ---
 .../boards/edb9xxx/cirrus_logic_edb9307.rst   | 13 ---
 .../boards/edb9xxx/cirrus_logic_edb9307a.rst  | 13 ---
 .../boards/edb9xxx/cirrus_logic_edb9312.rst   | 13 ---
 .../boards/edb9xxx/cirrus_logic_edb9315.rst   | 13 ---
 .../boards/edb9xxx/cirrus_logic_edb9315a.rst  | 12 ---
 arch/arm/Kconfig                              | 29 ++++---
 .../defaultenv-clep7212/init/mtdparts-nor     |  6 --
 .../defaultenv-clep7212/nv/autoboot_timeout   |  1 -
 .../nv/linux.bootargs.debug                   |  1 -
 ...{clps711x_defconfig => multi_v4_defconfig} |  9 ++-
 arch/arm/configs/multi_v5_v6_defconfig        |  1 -
 arch/arm/dts/ep7212-clep7212.dts              |  1 +
 arch/arm/mach-clps711x/common.c               | 80 +------------------
 arch/arm/mach-clps711x/lowlevel.c             |  2 +-
 19 files changed, 81 insertions(+), 205 deletions(-)
 delete mode 100644 Documentation/boards/cirrus-logic.rst
 create mode 100644 Documentation/boards/clep7212.rst
 delete mode 100644 Documentation/boards/edb9xxx/cirrus_logic_edb9301.rst
 delete mode 100644 Documentation/boards/edb9xxx/cirrus_logic_edb9302.rst
 delete mode 100644 Documentation/boards/edb9xxx/cirrus_logic_edb9302a.rst
 delete mode 100644 Documentation/boards/edb9xxx/cirrus_logic_edb9307.rst
 delete mode 100644 Documentation/boards/edb9xxx/cirrus_logic_edb9307a.rst
 delete mode 100644 Documentation/boards/edb9xxx/cirrus_logic_edb9312.rst
 delete mode 100644 Documentation/boards/edb9xxx/cirrus_logic_edb9315.rst
 delete mode 100644 Documentation/boards/edb9xxx/cirrus_logic_edb9315a.rst
 delete mode 100644 arch/arm/boards/clep7212/defaultenv-clep7212/init/mtdparts-nor
 delete mode 100644 arch/arm/boards/clep7212/defaultenv-clep7212/nv/autoboot_timeout
 delete mode 100644 arch/arm/boards/clep7212/defaultenv-clep7212/nv/linux.bootargs.debug
 rename arch/arm/configs/{clps711x_defconfig => multi_v4_defconfig} (88%)

-- 
2.56.1



