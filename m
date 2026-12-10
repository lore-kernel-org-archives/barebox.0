Delivery-date: Thu, 10 Dec 2026 18:12:42 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xbhhC-000ajM-1F
	for lore@lore.pengutronix.de;
	Thu, 10 Dec 2026 18:12:42 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id C77A820291D
	for <lore@pengutronix.de>; Thu, 10 Dec 2026 18:12:37 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=qlFuQpLb;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=l3D3xof8;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796922758;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=bQLY4l6jFeHdwYfxBW4yB6Vs4rtUo3xLpJWvjq0S2L0=;
	b=QikmsNuPCSOFgScps9EiX1qL+y8Wa6DpKBPdxVPc49KCGtfSjCaR2QjxSkYiHCMAKYypd7
	gw4vgwsfyF15f/vmVTq1aTWyn18Y6NGX0SYbZ9z/pLSGjpZUZMos7VRXDo+a3suGMXt+hQ
	qKKU9P2UqThoTSoyU+fKSOeP37ngBzujcW4RYCskgZk+jRA1ROQjRVMnqK8L/zM9qJxjHP
	A8+8kcqRaIbhZZCDd9mQf/EoJO6xF5cT2ZQFGOUyVl5/NEqDfpDMfl5fpluvfFx4k7hHLh
	4r+ofcIk8eAKpAtiXVZhtoeZ+Cl64QWbblCTusZWNiG+crYo7UEvCkO1vnX5Bg==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=qlFuQpLb;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=l3D3xof8;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796922758; a=rsa-sha256;
	cv=none;
	b=d7R+F8yw26IBhgvvDrZzDY2w7b4y7/UQaeKN4o8qddN/jMPMTeqt8m1yoPQFKX/kLEEY29
	l/YVe/T8Wab3GAglKzFuNtr+9eCCA02jXrg95hznPEzvk2rXtJVePcVjAY3VAQ6890KsCg
	mWRaVBQvPrnZTLOu7GU9NhttqfvBq0uT0lv4aYkQMLPqNUw2VZfU9+sIGvlh/ypa96bmEC
	c+gFdABvYXYhA+4dq36tF3JYos56cROGT/oyzQosnnxYHo2yXNQg5pYTl0UrWvSs8KPpY3
	1avhp++2v7ihaPvzBZO3wlPTamEjQWycxmkq1CIHYj/ue++v4aoI57wuXc4HQA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bQLY4l6jFeHdwYfxBW4yB6Vs4rtUo3xLpJWvjq0S2L0=; b=qlFuQpLbGxjNDB
	YLMCVsq8DYdP/PxYYbDTJicyDZViYn4J4aPtUetxqLPDxj3hY4xaphmyMxEk+EgevLkCn0Bnsc7Tl
	AHR8W/6k4w5absSCQ4wbFo+/Kxhj0zlaC+4/FI0jeNesihauqlIdTnvEM2iB/vxv88zLh46iN2TiV
	oFOOVKKLGgD1xnNCPo9Oo29cPDPsIUGVjH/t5lNDgZ7i5pG6jpRgQDwuoaSfkkgwjd8MIA8umZx+F
	HuSIB4muiWs7k81Zw436Dozm6HrXh5/rJ5okpQDOzrtR251G21KA1J9qcEYi5yaN2BkAP3+meTsel
	J61NEXOEJs3qahe8SmcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhgm-0000000G65G-2QHM;
	Thu, 10 Dec 2026 17:12:16 +0000
Received: from mail-lj1-x230.google.com ([2a00:1450:4864:20::230])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhgh-0000000G608-2cGw
	for barebox@lists.infradead.org;
	Thu, 10 Dec 2026 17:12:12 +0000
Received: by mail-lj1-x230.google.com with SMTP id 38308e7fff4ca-3b0081e51c5so576301fa.0
        for <barebox@lists.infradead.org>; Thu, 10 Dec 2026 09:12:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796922729; x=1797527529; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bQLY4l6jFeHdwYfxBW4yB6Vs4rtUo3xLpJWvjq0S2L0=;
        b=l3D3xof8vJVXdPnlftT4WJuFHAT7dmXprUDcWGcneJnRnSNch+6zjRGYAWRrtBqf/o
         0V59WWVgEb47f/mPqBspl/eBkyC3IZr8UP8S4rwCiAFlAzIQyYf5aUU2Q02OYpo1Kd7d
         NhNDY3IOezjpcPuW0INCFD/T6dx05azomPIf1w2keAGgIKtcVlVIK1oNmDPcT7Zbqf+A
         nlTmIHenfAxoTX6N/cf7/mMRBnEuwMHdSECA9ZzILXsHsIhOrv3WaBduq3fakKPv8Iof
         wCCrNHQvQS72EUzRzmpTtFPyoA05UU1eMhszsOO8U8pFykmMBKCu6m41OiLK/80660tq
         xz6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922729; x=1797527529;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bQLY4l6jFeHdwYfxBW4yB6Vs4rtUo3xLpJWvjq0S2L0=;
        b=u6wmHzRZPbdwpVvKPzbPuzZPph4N9jubQ4C68RWVN7gFLtycjnqdK+S15kD5zTjehI
         QXjOXgo6R4Oda3MxEP2Bs7Rk8jWP8lgtQeYT1lG/ZiF84CcIhmKu4waYWgrCWgLUpXXQ
         b5HxmDQXjHbOkFR9GiIff6/IDh+9GQQcSOmg5AaIjaNLgK+jmOfjLaIyDsSECNWlaG72
         9cq96tl8I/IfQ0jAMdLHK7HToPwrc4YzQFa2rTt6ex91o6XI5opI5/wCGsQOCa7HAUJD
         v6wj3vUCb6gplANmbntIDqqHXAcBe2I/ZtUyYNmik51Cx6ajEMh7mXgrU/CdZobJH6TE
         79nw==
X-Gm-Message-State: AB4q+uEG7v4nh/mQPuK7UREgD2F8P74G5zzKpbPEV0CHszJgwAPsdGPm
	D5uhLbkx2Mi7S2oQSDTRRp2O6WwOG7H0NEB15RVhiyZWS7qb1dXoL4X97cPwBswK
X-Gm-Gg: AZFdTZdICOfLz2TbMBd/wGhCPzLn1wc/HwAi4oB2IS4TnClytlKvSRKlgZHYe7RFIM+
	Dg3Y48RIGPAxisB2AWx4Dy93no7W9h0wsrUXOKeQnkgopEyG3wosBorxu5R0Sk2gO4iW6dPMQ1F
	g0f7Daxio0O8c/XPWKbjl5RdEjzeX2ckSADqUYGMdKL0Xpt8eok/SKAKey2hQr1aGv6kWgAfqcf
	21IKJb+CY9B4n62xSNW1fnFsjM6cpzmfKgnU7efjKoRhJyEXXpxPzWxjjL290GoHlenNcHlzsud
	p3v/8Q6snN8wSf0WF/EAjnqKr2AIXVDJBwVMqhsn687kh5A4bCViAGp/Ra4Frla7UoSj1QakfoX
	297dcIIDBfWb6DIOyis/xcQQDf5DC+v0zhLlF9TTgkQ2k1rcEc0T7L40N2uaVI1n7ROtT55y+Ag
	4mTs8Kpn12jJGMobnSqD5EkYVZf8745NUWMxBjTIuxtOQ/KWmY6fbIWpuCTY/viUIrUeXTRtjKr
	8g5Z1VlMJuG61AL06y4YL67YJYwTEb1hXC3vugtuaJuE1YJfE4m96KRgVhgoM2kZPxHr1r1UWn3
	MiBc2+u/niF/+xOLyzG5g4tAH189TDesxA==
X-Received: by 2002:a05:651c:e0c1:b0:3a8:380c:9fb6 with SMTP id 38308e7fff4ca-3b04480bba6mr14663861fa.28.1796922729308;
        Thu, 10 Dec 2026 09:12:09 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b2931dcd84sm234571fa.35.2026.12.10.09.12.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:12:08 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 04/10] ARM: configs: turn clps711x_defconfig into multi_v4_defconfig
Date: Thu, 10 Dec 2026 20:11:51 +0300
Message-ID: <20261210171157.1073216-5-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210171157.1073216-1-eagle.alexander923@gmail.com>
References: <20261210171157.1073216-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_091211_679051_C6A7E696 
X-CRM114-Status: GOOD (  11.04  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  clps711x_defconfig builds a single Cirrus Logic CLEP7212 board,
    a Cortex-less ARM720T design, i.e. ARMv4T code. multi_v5_v6_defconfig in
   turn carries the Synertronixx scb9328 board, an ARM920T design [...] 
 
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
                             [2a00:1450:4864:20:0:0:0:230 listed in]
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
X-Rspamd-Queue-Id: C77A820291D
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	RCVD_COUNT_THREE(0.00)[4];
	RCPT_COUNT_TWO(0.00)[2];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::230:received];
	ARC_NA(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	FREEMAIL_FROM(0.00)[gmail.com];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	MID_RHS_MATCH_FROM(0.00)[];
	TAGGED_RCPT(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Stat-Signature: rq4sdxx1nufkc5oa1kceqr4tjb6d97tg

clps711x_defconfig builds a single Cirrus Logic CLEP7212 board, a
Cortex-less ARM720T design, i.e. ARMv4T code. multi_v5_v6_defconfig in
turn carries the Synertronixx scb9328 board, an ARM920T design that is
just as much ARMv4T: ARCH_IMX1 selects CPU_ARM920T and CPU_ARM920T
selects CPU_32v4T. Both configs therefore compile for the same
instruction set and can be merged, which is what was done for the i.MX
and Versatile boards earlier.

Rename clps711x_defconfig to multi_v4_defconfig and add the board
support the scb9328 needs on top of the existing CLPS711x options:

  * ARCH_IMX + MACH_SCB9328 pull in ARCH_IMX1, CPU_ARM920T,
    CLOCKSOURCE_IMX_GPT, PINCTRL_IMX_IOMUX_V1, GPIO_IMX,
    DRIVER_SERIAL_IMX and HAS_DM9000 by way of select.
  * IMX_WEIM for the memory controller the NOR flash and the DM9000 are
    attached to. Without it the board has neither flash nor network.
  * NET + DRIVER_NET_DM9K for the on-board DM9000. DRIVER_NET_DM9K is
    guarded by HAS_DM9000, so the symbol only becomes visible once
    MACH_SCB9328 is enabled.

The remaining options of multi_v5_v6_defconfig are deliberately not
taken over: the SPI, I2C, NAND, USB, MCI, EEPROM and watchdog drivers
in there serve the i.MX25/i.MX27 boards and the Raspberry Pi, none of
which is built here.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 .../configs/{clps711x_defconfig => multi_v4_defconfig}   | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)
 rename arch/arm/configs/{clps711x_defconfig => multi_v4_defconfig} (88%)

diff --git a/arch/arm/configs/clps711x_defconfig b/arch/arm/configs/multi_v4_defconfig
similarity index 88%
rename from arch/arm/configs/clps711x_defconfig
rename to arch/arm/configs/multi_v4_defconfig
index 0fa34b5fc5..784f20ef65 100644
--- a/arch/arm/configs/clps711x_defconfig
+++ b/arch/arm/configs/multi_v4_defconfig
@@ -1,9 +1,11 @@
 CONFIG_ARCH_CLPS711X=y
+CONFIG_ARCH_IMX=y
 CONFIG_CLPS711X_RAISE_CPUFREQ=y
+CONFIG_MACH_SCB9328=y
 CONFIG_AEABI=y
 CONFIG_ARM_OPTIMZED_STRING_FUNCTIONS=y
+CONFIG_NAME="multi_v4_defconfig"
 # CONFIG_MEMINFO is not set
-CONFIG_NAME="clps711x_defconfig"
 CONFIG_MMU=y
 CONFIG_EXPERIMENTAL=y
 CONFIG_BAUDRATE=57600
@@ -28,8 +30,9 @@ CONFIG_CMD_TIMEOUT=y
 CONFIG_CMD_CRC=y
 CONFIG_CMD_CRC_CMP=y
 CONFIG_CMD_FLASH=y
-CONFIG_OFDEVICE=y
+CONFIG_NET=y
 CONFIG_OF_BAREBOX_DRIVERS=y
+CONFIG_DRIVER_NET_DM9K=y
 # CONFIG_SPI is not set
 CONFIG_MTD=y
 CONFIG_DRIVER_CFI=y
@@ -39,7 +42,7 @@ CONFIG_DISK=y
 CONFIG_DISK_WRITE=y
 CONFIG_DISK_INTF_PLATFORM_IDE=y
 # CONFIG_PINCTRL is not set
+CONFIG_IMX_WEIM=y
 CONFIG_FS_CRAMFS=y
 CONFIG_FS_FAT=y
-CONFIG_FS_FAT_LFN=y
 CONFIG_LZO_DECOMPRESS=y
-- 
2.56.1



