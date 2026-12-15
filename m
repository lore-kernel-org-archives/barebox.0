Delivery-date: Tue, 15 Dec 2026 15:13:52 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdTHs-002EyI-0d
	for lore@lore.pengutronix.de;
	Tue, 15 Dec 2026 15:13:52 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id A7EC12021DB
	for <lore@pengutronix.de>; Tue, 15 Dec 2026 15:13:51 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=ki1N6Gxa;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=HCuzw7ff;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797344032;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=Xtzc1otC+X7STgf/PnKEurUf7wot/8trAADlb8jPEVI=;
	b=gpjCqFCWFkHOYVPg/4G3CGzff1V41jS641BUriKxEZBpWFlw+jNMBseALzbwsChsADI/Ju
	TfxkjAP55CVF6bjILlld4xuOYUMh9+FAvQjWwK1Ts7RxijhIsO0H42m0PWMYn7/QnT83xy
	JeVz3RqASsQVTASneCFqsEuT2Dok7o1WpCDS6px/BN+xLsb9taYSfW4hIEmpfA/sL0m5xA
	ekN9Z70zFNi4rZt8sK2VaX7Q6CKz64UyGJWu02fhIjjWjyL1OmOE+jQvIItAnsra8gBBPX
	mPf27EXl7UzCfVtpEG2lSs7pJC1D1dtmAkqASvXwWwNa6xopEjXPf47QqK0Mlw==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=ki1N6Gxa;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=HCuzw7ff;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797344032; a=rsa-sha256;
	cv=none;
	b=SH1vbmaSGV5jLcy159XCH1ZS1RFDr4KyTIDrtb6OnrH66Gn1US+gH3Zd9zT/H7iGgiQzUd
	d5+DuwDvIKk0uIxpUmgrly8VvseYlzQv+AYhqxfPwRvkYn5g3Q+fLeRe1yZ92ct8ZmoazT
	rxPNn3jij73vM0kSXIK0X2kEINYEqb46Tmxh08Ea9SilBgfRXzPh7dQdLhRD7hKxm762DE
	iKH6a9JltI7+CPD5VAMmHK6A3u0o9W80xoPQeP5ZabnfH7y33sKbaH6cro6m3rRZPepjNS
	6gyC54/yqrLVrK3nwk55Cpu20w4m9z/+Z/iw1dQLP7MOC+9fcwblt8u/As2Qnw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Xtzc1otC+X7STgf/PnKEurUf7wot/8trAADlb8jPEVI=; b=ki1N6GxaMdNKVHM407Y+DFQelH
	+2HYnFaDL120Kf8ngXTYIqef7E8BbRLwDOVt2HsIDBlK6fPZo0jxWw8vTk01+7xphcs0gu28OlWw5
	I7r8sCRdBffUT4/RspJ/XKeeY2e6mUNJTPqDJPllG9XrVbn76J11nQQDJ9fECZakz2APE8v7bMtD/
	1w5BHjnDBZGvZOBfF6oK0wX/eGAhir6RRkhPPEZ4tsOiv6FQnTfjTeptlwI+YVGJq0JbovJ7D0MJI
	3wdtCxA1m5FVym1dn3iMJurgKM9OFPhHvs+dQaxjDDQfgt5Ly7q1OYEVkUgcl1hSMgHKwrsA5SZq7
	rfwCVPeA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTEt-0000000Ami4-1d7X;
	Tue, 15 Dec 2026 14:10:47 +0000
Received: from mail-lj1-x22a.google.com ([2a00:1450:4864:20::22a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTEq-0000000Amh4-24sh
	for barebox@lists.infradead.org;
	Tue, 15 Dec 2026 14:10:46 +0000
Received: by mail-lj1-x22a.google.com with SMTP id 38308e7fff4ca-3b22635df33so8408951fa.1
        for <barebox@lists.infradead.org>; Tue, 15 Dec 2026 06:10:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343842; x=1797948642; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xtzc1otC+X7STgf/PnKEurUf7wot/8trAADlb8jPEVI=;
        b=HCuzw7ffVwjxCzYy1z9v9ZE2dK2voqfqIMwbCh0aUs6Lqh+5jebnvzvC/uW0LkMa4+
         RmIM3rLOb2A+bvQVLxvZXp+bswo5rklCBktWV/oqnKMXO91ZuPx3kGvo5HtI8aw9yfcw
         3b+9cDs/XGc7NZqz18e6B/vr0kBokSlNQZb2gmJxpNDtiNXO03FFECO5WoFtjGTiR1jh
         x7rJABJu7NAYRq11q2El7RNaB7toNg35zic8u/x8EETodE2j57FO1TnwIYUO13ctvFmb
         K6jDJceTUNrwtx24mhJndbO7PMijbviKnKc2lxoPCfP9h+Wxb0YMevyd1OtzLAYc8o8U
         l0CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343842; x=1797948642;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xtzc1otC+X7STgf/PnKEurUf7wot/8trAADlb8jPEVI=;
        b=0IrtnOYpMw/igVHJG7BX3zoMhUwIVd5FqwKcEBfBMtDhjHlBxDXOubqi8Lynbblom4
         heS85f3wBxoL2NHty2IRfeMCaPXuP6Mn8pYxe8tR8AwQlSq4E64PMaEW6QrtgzJXGQ4K
         1e7iTfv/cjDl2dkeRXbs3u7DW/mRGqZehio/m3rIJaU6C14SRPJNrD78LuYmJoRqNohM
         6NbmIh/iSXX/hwZGBTndapXG4Hl11DjEio96PcurSDbtOPHMnpYP+tvBEpopcZpQy2hG
         yg0jnoTH2+VtOo5EI2ioBRDS5ZglF6LB18wdzYfew7BuyC4qUo5Uf2iRLWCUM4MsZqRt
         8STA==
X-Gm-Message-State: AB4q+uFFBDdoU1YZUQvjm+SxBKwn80inT+jQetSqpTUFfU/LMZiAksxO
	2PzUax+8y66xfbAfB3Sy2VP9peslH22aVioP9Ib6zySaCcUtydIRFkKeZoNZEsQ7
X-Gm-Gg: AZFdTZcNFVK7MLCZLUzQXDAweZ2k4E3/vsBo875+NheJGMb4CSPsuac9Uxnlqd7Lj73
	RxbKg4eR5yZ8+g2c3WxdqJ2XLlWgJr1jhPQWF8JPQrazjc8IlmgiQCg82PYsZGRd+gqn/9/3o/J
	/jmbYEdBgzC1Ufrvk3djkOBRssJocQqY/n0yuXOeTL9vXEC5c7nx5uPKE+wEtkLp6qG9X2XNYHd
	jaginrS9SHbmsynzyjCcmVrCQs+6lEvt0rF2SoeKrjfHwjoU+aFkfCvXkyZbEp0PzsKWXby4BJe
	lcf1zIqTden4xpct9tgWDsN/SB6SWBm+oR+dS7+/AWmYzwVPXBS1ZA6u8SfwBogAZffBgxhG986
	bsXLNDbfj7UK0n9yr2NwWLoXI6kJwfqMCRUB4bC4xS5baT1o71HO7DaQZYfWNgtexXNlEZbH+1C
	JkIalFKMbLjea346pBeZ3jupYcuEjeLxSqXXahffMCjn6MV9FVBpQam40WtZxErfeTuMGNgSP+0
	6s6WHk9jTbUED6Ta1qct1rHFFSyu+r/r30wz46FGSFyKidOj760LPLssykeRT6LffFhFwQOBKpi
	01utJswOR1BmPJxm346yDUonUgfPn0xKqHMupCWrEqW0ISH8sGxhG6m5OxHRtZMnt+aPDekw3gt
	IQW585FSsm+tEZ7I=
X-Received: by 2002:a05:651c:a162:b0:3b0:1ef3:74b2 with SMTP id 38308e7fff4ca-3b87523ab64mr9362791fa.15.1797343841717;
        Tue, 15 Dec 2026 06:10:41 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b8d9d7db71sm4601801fa.9.2026.12.15.06.10.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:10:41 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 00/17] remove leftovers of removed architectures and SoCs
Date: Tue, 15 Dec 2026 17:10:19 +0300
Message-ID: <20261215141036.2225194-1-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_061044_794197_375A122B 
X-CRM114-Status: GOOD (  12.90  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Several architectures and SoCs were removed from barebox,
   but parts of their support stayed behind: documentation pages, the last drivers,
    stale machine types, headers nothing includes anymore, and Kc [...] 
 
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
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:22a listed in]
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
X-Rspamd-Queue-Id: A7EC12021DB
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::22a:received];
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
X-Stat-Signature: 5owcecihg54rq5t4m51co1d38j9kacq5

Several architectures and SoCs were removed from barebox, but parts of
their support stayed behind: documentation pages, the last drivers, stale
machine types, headers nothing includes anymore, and Kconfig options that
can no longer be reached because the symbol they depend on does not exist.

Everything here is unreachable code. Rather than deleting it piecemeal,
this series removes the leftovers in one go, so that a later search for a
removed SoC name does not turn up false hits.

The RK3399 removal is the bulk of it, since that SoC is gone but its
debug UART option, DMC support, register header, PLL table and pinctrl
data were still present. Two helpers that only the RK3399 DMC code used
go away with it, as does the AMBA device creation pair that nothing calls.

Verified by building multi_v7_defconfig, multi_v5_v6_defconfig (the only
config with PXA) and rockchip_v8_defconfig; every patch builds on its own
and checkpatch is clean.

Alexander Shiyan (17):
  doc: remove documentation for removed boards and architectures
  ARM: digic: remove the remaining DIGIC support
  ARM: nomadik: remove the remaining Nomadik support
  ARM: uemd: remove the UEMD clock source driver
  gpio: davinci: drop the reference to the removed ARCH_DAVINCI symbol
  usb: musb: drop conditions on removed architecture symbols
  ARM: mach-types: drop machine types of removed boards
  ARM: mach-types: drop machine types and helpers nobody uses
  ARM: i.MX: delete unused mach/imx/iomux-mx50.h
  ARM: OMAP: delete the unused mach/omap/intc.h
  ARM: pxa: delete the unused mach/pxa/regs-intc.h and regs-ost.h
  ARM: rockchip: drop the unreachable RK3399 debug UART option
  ARM: rockchip: dmc: remove the leftover RK3399 support
  ARM: rockchip: drop the now unused rk3399-regs.h
  clk: rockchip: drop the unreachable RK3399 PLL support
  pinctrl: rockchip: drop the unreachable RK3399 support
  amba: drop the unused device creation helpers

 Documentation/boards/davinci.rst         |  53 --
 Documentation/boards/digic.rst           |  16 -
 Documentation/boards/kvx/kalray-k200.rst |  11 -
 Documentation/boards/uemd.rst            |  40 -
 arch/arm/boards/stm32mp13xx-dk/board.c   |   3 -
 arch/arm/dts/digic4.dtsi                 |  45 --
 arch/arm/include/asm/mach-types.h        | 464 -----------
 arch/arm/mach-rockchip/dmc.c             |  39 +-
 common/Kconfig.debug_ll                  |  11 +-
 drivers/clk/rockchip/clk-pll.c           | 278 +------
 drivers/clk/rockchip/clk.h               |  23 +-
 drivers/clocksource/Kconfig              |  12 -
 drivers/clocksource/Makefile             |   3 -
 drivers/clocksource/digic.c              |  84 --
 drivers/clocksource/nomadik.c            | 143 ----
 drivers/clocksource/uemd.c               | 119 ---
 drivers/gpio/Kconfig                     |  12 +-
 drivers/gpio/Makefile                    |   1 -
 drivers/gpio/gpio-digic.c                | 167 ----
 drivers/mtd/nand/raw/Kconfig             |   6 -
 drivers/mtd/nand/raw/Makefile            |   1 -
 drivers/mtd/nand/raw/nomadik_nand.c      | 238 ------
 drivers/net/at91_ether.c                 |  25 +-
 drivers/pinctrl/pinctrl-rockchip.c       | 144 +---
 drivers/pinctrl/pinctrl-rockchip.h       |   1 -
 drivers/serial/Kconfig                   |   4 -
 drivers/serial/Makefile                  |   1 -
 drivers/serial/serial_digic.c            | 127 ----
 drivers/usb/musb/musb_core.h             |   8 +-
 drivers/usb/musb/musb_host.c             |   2 -
 include/linux/amba/bus.h                 |  43 --
 include/mach/imx/iomux-mx50.h            | 929 -----------------------
 include/mach/omap/intc.h                 |  50 --
 include/mach/pxa/regs-intc.h             |  36 -
 include/mach/pxa/regs-ost.h              |  36 -
 include/mach/rockchip/atf.h              |   3 -
 include/mach/rockchip/debug_ll.h         |   6 -
 include/mach/rockchip/dmc.h              |   1 -
 include/mach/rockchip/rk3399-regs.h      |  17 -
 39 files changed, 23 insertions(+), 3179 deletions(-)
 delete mode 100644 Documentation/boards/davinci.rst
 delete mode 100644 Documentation/boards/digic.rst
 delete mode 100644 Documentation/boards/kvx/kalray-k200.rst
 delete mode 100644 Documentation/boards/uemd.rst
 delete mode 100644 arch/arm/dts/digic4.dtsi
 delete mode 100644 drivers/clocksource/digic.c
 delete mode 100644 drivers/clocksource/nomadik.c
 delete mode 100644 drivers/clocksource/uemd.c
 delete mode 100644 drivers/gpio/gpio-digic.c
 delete mode 100644 drivers/mtd/nand/raw/nomadik_nand.c
 delete mode 100644 drivers/serial/serial_digic.c
 delete mode 100644 include/mach/imx/iomux-mx50.h
 delete mode 100644 include/mach/omap/intc.h
 delete mode 100644 include/mach/pxa/regs-intc.h
 delete mode 100644 include/mach/pxa/regs-ost.h
 delete mode 100644 include/mach/rockchip/rk3399-regs.h



