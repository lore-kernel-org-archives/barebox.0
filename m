Delivery-date: Tue, 15 Dec 2026 16:52:08 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdUoy-002GG0-0u
	for lore@lore.pengutronix.de;
	Tue, 15 Dec 2026 16:52:08 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 7B60F200591
	for <lore@pengutronix.de>; Tue, 15 Dec 2026 16:52:03 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=TuMJeWle;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="mP//wfER";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797349924;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=et4E3iOPKlMwkpuZsulzryweB0vlYjLDNeOYtlwyJns=;
	b=YBns0cveDHA3oEA63jOD8xsn7RnkOsscCcgtUlgSxnhMAi63ipT0TB0W7f/6eWFeB9x9JB
	5C4x2gCTzsHQ9/TsU+oyBJxHbBDVSFENy6iQh9GTUZ9PWybKxfjIQoE8kDv/f/qkzI3v1H
	wHd/B5SydIzkUqNoIQY9e/RMntCqOIf3zCi6BvZePTOQaZEUriIjG9vrqVDOReoqD1aoWq
	NPanJ14ptIVOWDOa7ofuxopREpZ5sUmQI6ZBQoACToIk9s1cojy4FWbJoTInj/UGYpF0E1
	cVP5IKBQo+ZMgwx3Fn9m09Qy06XNSdGIbtVKH3cjNXTpFcnr8OsOB/ROlywB3A==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=TuMJeWle;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="mP//wfER";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797349924; a=rsa-sha256;
	cv=none;
	b=dR7KG7n4K2HmAZLLL2tmtBFKn+f2E00QUl2PA7Xp42NOBtcrpM+V4ZqwoTnjyyxQTLaSCN
	C7c42gPTxJtP+szxkMUT0wQZfkyCdMBXkclld4Is/eqeM94i/yYSDNLh7Z2ddMvZEDjTpy
	Bu2/zOxMlKVMZox6ZbFZceoNw9NBQYkrgJqirKi00CE3/cvLuqWXvCDID6ipWN1AQVnFyd
	IntIaRUQ+OGSIXTV95IoWXFglQ4rEN4Dtm1MwyDOeCQiwwMEwO9FNInj2286+QVxiUacT3
	Z7CIPcgzfM+tZpoU93rLIlG11ltDyVcqoCQANIzJ3GxfOIhF3EFTE+jr1fLY8A==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=et4E3iOPKlMwkpuZsulzryweB0vlYjLDNeOYtlwyJns=; b=TuMJeWleaHWIRj
	D5XRrHKnFGTY4nKDULGUKNSV8WncJOKZvo42ZH7kqUbFoANYDsBPBXbgf1hqbJmboX0sosnpwXHwJ
	LQkenEg0W9HU7Ls3DW7p+ZUHPQI3aRGTNwIEdNlaIn+/T3w3in7QJSxbCZEkfh8woUQO4TLKJ7mI5
	wMU2Hae3s5AcNFdNPKVc/b01k4p9ti/sv2lGzNZVN9PZ0yPmEr6ifS/oPTir8IYf+BwWfnpYNRsR5
	hKzU1r2noEh6//okTEdAao+y/WJkMJqgTgMzJampINqTUXBK45Hd1TGiK7CqJloCt4MROc+gkZamr
	P0wBhV7Yo9TSfEh7bhDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTEv-0000000Aml0-3Car;
	Tue, 15 Dec 2026 14:10:49 +0000
Received: from mail-lf1-x130.google.com ([2a00:1450:4864:20::130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTEs-0000000AmhR-1mNL
	for barebox@lists.infradead.org;
	Tue, 15 Dec 2026 14:10:48 +0000
Received: by mail-lf1-x130.google.com with SMTP id 2adb3069b0e04-5c39cf38c31so442055e87.3
        for <barebox@lists.infradead.org>; Tue, 15 Dec 2026 06:10:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343844; x=1797948644; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=et4E3iOPKlMwkpuZsulzryweB0vlYjLDNeOYtlwyJns=;
        b=mP//wfERQj5lunyBV+hNenCCtWbDQieBfAVSpYhkcKMlGv0ALmXmHSO1e+FqH4vubq
         QYGgBXFWJcYZ8gornjkYR+HECPMcZSeoOCJO2+b/ZeGG89P90o0DHEgAB1VprjyLo/M4
         y2fvk5rL342xG2OduJxYIU98N7ZGiYVd/6flBL83lXTZWb9pNfBy6pm6EwKGBvNxXTx0
         OGuYKVYXYY1zsa7xr77NeJRIQ4AQtqEkrxlsNQRI0MC6KG40Jo/wKZNlRhw4BEHJkGlu
         mFZrrS1tg+je3djXTieseLGLhPRxeCTWWRK9alkL6X6MHDk3WxukclvLXyuIaUfJBaxE
         LsQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343844; x=1797948644;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=et4E3iOPKlMwkpuZsulzryweB0vlYjLDNeOYtlwyJns=;
        b=kgyZL3PbW7YbaG2aJE2x9g3sF6O1fqmAynJMm/t8Re0h6EIE33E8Gb7fLIXGb9KYaK
         8qT7EF8kOS/6x26AFeWWHEuph6Gdbp57uTYFBJW8UvVbK7DM07dPA0JuBjMJwr+YPBlh
         jVpouF0/tWAbsgexXlarBq4W5Bp0N0RY4lL7WE7+JOx+nDpg8IZS7JpN38J7x28en9gL
         wvHSN0HFs/9uRGS5Vqfv9gVN13qTW+TIzdDAINnxmJ6LyyLHQITlMT3zLjghb73Be6kq
         7/kBDZX0o7R8KeVFtpbE5T8bn0xG2CZQDJe3JI+R/TGPoW8iXYkx3KrSD3li1+yeRdEz
         0VrA==
X-Gm-Message-State: AB4q+uEkr0f00xPyVunGq7gWdKjy7OdHFmvkJBjuUCDQRI4VAI9gKl90
	LCIkruWqkTnWusersx1saIZkSKqk4vI6UvCMB3QhXTY/V64aHAiJc47bURwUmdYZ
X-Gm-Gg: AZFdTZemGYs+Km61+KeJ3IjFYFa7e5QE7wHFFeXEeDd15CjXKW0nsAR3loTgbGkiEEj
	r3NwIEdyHf/KRIw5TT+lULjYepXtMsFfRJkELgz3D8vphe4owhbkOx6rPd3cBSC9ZDRPoKhu8ap
	6VmHBJhKjdtqn+BzcvTVQtcxPEzqgFgZMgC3v55mC5j1k1uXmPRJLEqgUKFyW4RuvtDlGg2yIRd
	nvfSUezN9wcQGtc9xi4zDeN2acp0j0VYKvUVbkxq7NahLf0kCcqR0jnf7AKak0l66RLVIRzqIyQ
	634hXicfO3p+CJMDgqF8qzLBJuqtyobRtpc7zVL0U9WfNjr6pxSTbGKWl3fB2nGhtIstCyxX3XR
	yBXHUlqobOkVPEDZCm5tcbLJW7PPceKvPZljQeUlBr2bulqa35jbBp+/ohqWF3t7OkAK5b1aaj5
	3yMjvOm2MPAqcjOrDJqjqEeHgw8tT2Wj616fcQK7bzUxwKBQq206rm3i+1vY8JNI1gkQk8pRzH2
	RUe9DUXgf9npkrh9bT9MRUOES0k2QvtsIifXb9EJfnP0twC+YUyBWmBbMpcsWhqR6wrjaCGiAHT
	WkPu/adesLZOecrVbeM8uSuMbLZNSSbuEcxjCb1k+oNO/ReRVCVQk+WUOgMEk3WwRN618MSLIKJ
	IOi1XgYKmq46Rz4LP
X-Received: by 2002:a05:6512:1598:b0:5c3:6c6d:ac86 with SMTP id 2adb3069b0e04-5c53f01c057mr948340e87.10.1797343843797;
        Tue, 15 Dec 2026 06:10:43 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b8d9d7db71sm4601801fa.9.2026.12.15.06.10.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:10:43 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 02/17] ARM: digic: remove the remaining DIGIC support
Date: Tue, 15 Dec 2026 17:10:21 +0300
Message-ID: <20261215141036.2225194-3-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215141036.2225194-1-eagle.alexander923@gmail.com>
References: <20261215141036.2225194-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_061046_717465_50E2ECBD 
X-CRM114-Status: GOOD (  20.91  )
X-Spam-Score: -1.8 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The Canon DIGIC architecture is gone since 95484f3b88 ("ARM:
    remove canon-a1100 support"), but the GPIO, serial and clocksource drivers
    are still in the tree. None of them can be built anymore: serial [...] 
 
 Content analysis details:   (-1.8 points, 5.0 required)
 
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
                             [2a00:1450:4864:20:0:0:0:130 listed in]
                             [list.dnswl.org]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
  0.0 URIBL_BLOCKED          ADMINISTRATOR NOTICE: The query to URIBL was blocked.
                             See
                             http://wiki.apache.org/spamassassin/DnsBlocklists#dnsbl-block
                              for more information.
                             [URI: wikia.com]
                             [URI: gc.dev]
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
X-Rspamd-Queue-Id: 7B60F200591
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::130:received];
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
X-Stat-Signature: 5h7eyc6wsiejm4i5p9y6kaiwh1k6wm6z

The Canon DIGIC architecture is gone since 95484f3b88 ("ARM: remove
canon-a1100 support"), but the GPIO, serial and clocksource drivers are
still in the tree. None of them can be built anymore: serial_digic.c
includes mach/digic/uart.h, which was removed together with the
architecture, and the remaining Kconfig entries depend on the no longer
existing ARCH_DIGIC symbol, so they are not even selectable.

The device tree source digic4.dtsi is orphaned as well, no board
includes it and it is not part of any build.

Remove the drivers together with their Kconfig and Makefile entries and
drop the unused device tree include.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/arm/dts/digic4.dtsi      |  45 ---------
 drivers/clocksource/Kconfig   |   4 -
 drivers/clocksource/Makefile  |   1 -
 drivers/clocksource/digic.c   |  84 -----------------
 drivers/gpio/Kconfig          |   4 -
 drivers/gpio/Makefile         |   1 -
 drivers/gpio/gpio-digic.c     | 167 ----------------------------------
 drivers/serial/Kconfig        |   4 -
 drivers/serial/Makefile       |   1 -
 drivers/serial/serial_digic.c | 127 --------------------------
 10 files changed, 438 deletions(-)
 delete mode 100644 arch/arm/dts/digic4.dtsi
 delete mode 100644 drivers/clocksource/digic.c
 delete mode 100644 drivers/gpio/gpio-digic.c
 delete mode 100644 drivers/serial/serial_digic.c

diff --git a/arch/arm/dts/digic4.dtsi b/arch/arm/dts/digic4.dtsi
deleted file mode 100644
index 051d8aad44..0000000000
--- a/arch/arm/dts/digic4.dtsi
+++ /dev/null
@@ -1,45 +0,0 @@
-/ {
-	#address-cells = <1>;
-	#size-cells = <1>;
-
-	compatible = "canon,digic4";
-
-	chosen { };
-
-	timer0: timer@c0210000 {
-		compatible = "canon,digic-timer";
-		reg = <0xc0210000 0x1c>;
-		status = "disabled";
-	};
-
-	timer1: timer@c0210100 {
-		compatible = "canon,digic-timer";
-		reg = <0xc0210100 0x1c>;
-		status = "disabled";
-	};
-
-	timer2: timer@c0210200 {
-		compatible = "canon,digic-timer";
-		reg = <0xc0210200 0x1c>;
-		status = "disabled";
-	};
-
-	/*
-	 * I don't know real max GPIO number but this page
-	 *   http://magiclantern.wikia.com/wiki/Register_Map#GPIO_Ports
-	 * says about 93 pins on 5DMkIII.
-	 * Assume that DIGIC4 has at least 96 pins.
-	 * So resource size is 96 * 4 = 0x180.
-	 */
-	gpio: gpio@c0220000 {
-		compatible = "canon,digic-gpio";
-		reg = <0xc0220000 0x180>;
-		#gpio-cells = <2>;
-		gpio-controller;
-	};
-
-	uart: uart@c0800000 {
-		compatible = "canon,digic-uart";
-		reg = <0xc0800000 0x1c>;
-	};
-};
diff --git a/drivers/clocksource/Kconfig b/drivers/clocksource/Kconfig
index ef4ed6f820..a86bb63516 100644
--- a/drivers/clocksource/Kconfig
+++ b/drivers/clocksource/Kconfig
@@ -20,10 +20,6 @@ config CLOCKSOURCE_CLPS711X
 	bool "CLPS711x clock source" if COMPILE_TEST
 	depends on ARCH_CLPS711X || COMPILE_TEST
 
-config CLOCKSOURCE_DIGIC
-	bool "DIGIC clock source" if COMPILE_TEST
-	depends on ARCH_DIGIC || COMPILE_TEST
-
 config CLOCKSOURCE_DUMMY_RATE
 	int
 	prompt "dummy clocksource rate"
diff --git a/drivers/clocksource/Makefile b/drivers/clocksource/Makefile
index 3850abd6f2..af3deb6112 100644
--- a/drivers/clocksource/Makefile
+++ b/drivers/clocksource/Makefile
@@ -3,7 +3,6 @@ obj-$(CONFIG_AMBA_SP804) += amba-sp804.o
 obj-$(CONFIG_ARM_SMP_TWD) += arm_smp_twd.o
 obj-$(CONFIG_CLOCKSOURCE_BCM283X) += bcm2835.o
 obj-$(CONFIG_CLOCKSOURCE_CLPS711X) += clps711x.o
-obj-$(CONFIG_CLOCKSOURCE_DIGIC)   += digic.o
 obj-$(CONFIG_CLOCKSOURCE_EFI) += efi.o
 obj-$(CONFIG_CLOCKSOURCE_EFI_X86) += efi_x86.o
 obj-$(CONFIG_CLOCKSOURCE_MVEBU)   += mvebu.o
diff --git a/drivers/clocksource/digic.c b/drivers/clocksource/digic.c
deleted file mode 100644
index 38c4bd7dd2..0000000000
--- a/drivers/clocksource/digic.c
+++ /dev/null
@@ -1,84 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-only
-/*
- * Copyright (C) 2013, 2014 Antony Pavlov <antonynpavlov@gmail.com>
- *
- * This file is part of barebox.
- */
-
-#include <common.h>
-#include <io.h>
-#include <init.h>
-#include <clock.h>
-#include <linux/err.h>
-
-#define DIGIC_TIMER_CLOCK 1000000
-
-#define DIGIC_TIMER_CONTROL 0x00
-#define DIGIC_TIMER_VALUE 0x0c
-
-static void __iomem *timer_base;
-
-static uint64_t digic_cs_read(void)
-{
-	return (uint64_t)(0xffff - readl(timer_base + DIGIC_TIMER_VALUE));
-}
-
-static struct clocksource digic_cs = {
-	.read	= digic_cs_read,
-	.mask   = CLOCKSOURCE_MASK(16),
-	.priority = 60,
-};
-
-static int digic_timer_probe(struct device *dev)
-{
-	struct resource *iores;
-	/* use only one timer */
-	if (timer_base)
-		return -EBUSY;
-
-	iores = dev_request_mem_resource(dev, 0);
-	if (IS_ERR(iores)) {
-		dev_err(dev, "could not get memory region\n");
-		return PTR_ERR(iores);
-	}
-	timer_base = IOMEM(iores->start);
-
-	clocks_calc_mult_shift(&digic_cs.mult, &digic_cs.shift,
-		DIGIC_TIMER_CLOCK, NSEC_PER_SEC, 1);
-
-	/* disable timer */
-	writel(0x80000000, timer_base + DIGIC_TIMER_CONTROL);
-
-	/* magic values... divider? */
-	writel(0x00000002, timer_base + 0x04);
-	writel(0x00000003, timer_base + 0x14);
-
-	/* max counter value */
-	writel(0x0000ffff, timer_base + 0x08);
-
-	init_clock(&digic_cs);
-
-	/* enable timer */
-	writel(0x00000001, timer_base + DIGIC_TIMER_CONTROL);
-	/* start timer */
-	writel(0x00000001, timer_base + 0x10);
-
-	return 0;
-}
-
-static __maybe_unused struct of_device_id digic_timer_dt_ids[] = {
-	{
-		.compatible = "canon,digic-timer",
-	}, {
-		/* sentinel */
-	}
-};
-MODULE_DEVICE_TABLE(of, digic_timer_dt_ids);
-
-static struct driver digic_timer_driver = {
-	.probe	= digic_timer_probe,
-	.name	= "digic-timer",
-	.of_compatible = DRV_OF_COMPAT(digic_timer_dt_ids),
-};
-
-coredevice_platform_driver(digic_timer_driver);
diff --git a/drivers/gpio/Kconfig b/drivers/gpio/Kconfig
index 7cb3c7610a..16662bc1e2 100644
--- a/drivers/gpio/Kconfig
+++ b/drivers/gpio/Kconfig
@@ -24,10 +24,6 @@ config GPIO_PINCONF
 	  on the GPIO line without having to interact directly with
 	  the pinctrl subsystem.
 
-config GPIO_DIGIC
-	bool "GPIO support for Canon DIGIC"
-	depends on ARCH_DIGIC || COMPILE_TEST
-
 config GPIO_74164
 	bool "Generic SPI attached shift register"
 	depends on SPI
diff --git a/drivers/gpio/Makefile b/drivers/gpio/Makefile
index 218e229ab2..44dfa147ee 100644
--- a/drivers/gpio/Makefile
+++ b/drivers/gpio/Makefile
@@ -6,7 +6,6 @@ obj-$(CONFIG_GPIO_74XX_MMIO)	+= gpio-74xx-mmio.o
 obj-$(CONFIG_MACH_MIPS_ATH79)	+= gpio-ath79.o
 obj-$(CONFIG_GPIO_DAVINCI)	+= gpio-davinci.o
 obj-$(CONFIG_GPIO_CLPS711X)	+= gpio-clps711x.o
-obj-$(CONFIG_GPIO_DIGIC)	+= gpio-digic.o
 obj-$(CONFIG_GPIO_GENERIC)	+= gpio-generic.o
 obj-$(CONFIG_GPIO_IMX)		+= gpio-imx.o
 obj-$(CONFIG_GPIO_LIBFTDI1)	+= gpio-libftdi1.o
diff --git a/drivers/gpio/gpio-digic.c b/drivers/gpio/gpio-digic.c
deleted file mode 100644
index 10e0f5787d..0000000000
--- a/drivers/gpio/gpio-digic.c
+++ /dev/null
@@ -1,167 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-only
-// SPDX-FileCopyrightText: 2013 Antony Pavlov <antonynpavlov@gmail.com>
-
-#include <common.h>
-#include <malloc.h>
-#include <errno.h>
-#include <io.h>
-#include <gpio.h>
-#include <init.h>
-
-/*
- * See http://magiclantern.wikia.com/wiki/Register_Map#GPIO_Ports
- */
-
-#define DIGIC_GPIO_IN_LVL	1
-#define DIGIC_GPIO_OUT_LVL	2
-#define DIGIC_GPIO_DIR	4
-#define DIGIC_GPIO_TRISTATE	8
-
-struct digic_gpio_chip {
-	void __iomem		*base;
-	struct gpio_chip	gc;
-};
-
-#define to_digic_gpio_chip(c) container_of(c, struct digic_gpio_chip, gc)
-
-static inline uint32_t digic_gpio_readl(struct digic_gpio_chip *chip,
-					uint32_t offset)
-{
-	return readl(chip->base + 4 * offset);
-}
-
-static inline void digic_gpio_writel(struct digic_gpio_chip *chip,
-					uint32_t value, uint32_t offset)
-{
-	writel(value, chip->base + 4 * offset);
-}
-
-static int digic_gpio_get_value(struct gpio_chip *gc, unsigned offset)
-{
-	struct digic_gpio_chip *chip = to_digic_gpio_chip(gc);
-
-	if (offset >= gc->ngpio)
-		return -EINVAL;
-
-	return digic_gpio_readl(chip, offset) & DIGIC_GPIO_IN_LVL;
-}
-
-static int digic_gpio_set_value(struct gpio_chip *gc, unsigned offset,
-					int value)
-{
-	struct digic_gpio_chip *chip = to_digic_gpio_chip(gc);
-	uint32_t t;
-
-	if (offset >= gc->ngpio)
-		return -EINVAL;
-
-	t = digic_gpio_readl(chip, offset);
-	/* Port direction (1 = OUT, 0 = IN) */
-	if (value)
-		t |= DIGIC_GPIO_OUT_LVL;
-	else
-		t &= ~(DIGIC_GPIO_OUT_LVL);
-	digic_gpio_writel(chip, t, offset);
-
-	return 0;
-}
-
-static int digic_gpio_direction_input(struct gpio_chip *gc, unsigned offset)
-{
-	struct digic_gpio_chip *chip = to_digic_gpio_chip(gc);
-	uint32_t t;
-
-	if (offset >= gc->ngpio)
-		return -EINVAL;
-
-	t = digic_gpio_readl(chip, offset);
-	/* Port direction (1 = OUT, 0 = IN) */
-	t &= ~(DIGIC_GPIO_DIR);
-	digic_gpio_writel(chip, t, offset);
-
-	return 0;
-}
-
-static int digic_gpio_direction_output(struct gpio_chip *gc, unsigned offset,
-		int value)
-{
-	struct digic_gpio_chip *chip = to_digic_gpio_chip(gc);
-	uint32_t t;
-
-	if (offset >= gc->ngpio)
-		return -EINVAL;
-
-	t = digic_gpio_readl(chip, offset);
-	/* Port direction (1 = OUT, 0 = IN) */
-	t |= DIGIC_GPIO_DIR;
-	digic_gpio_writel(chip, t, offset);
-
-	return digic_gpio_set_value(gc, offset, value);
-}
-
-static struct gpio_ops digic_gpio_ops = {
-	.direction_input = digic_gpio_direction_input,
-	.direction_output = digic_gpio_direction_output,
-	.get = digic_gpio_get_value,
-	.set = digic_gpio_set_value,
-};
-
-static int digic_gpio_probe(struct device *dev)
-{
-	struct resource *iores;
-	struct digic_gpio_chip *chip;
-	struct resource *res;
-	resource_size_t rsize;
-	int ret = -EINVAL;
-
-	chip = xzalloc(sizeof(*chip));
-
-	res = dev_get_resource(dev, IORESOURCE_MEM, 0);
-	if (!res)
-		goto err;
-
-	rsize = resource_size(res);
-	chip->gc.ngpio = rsize / sizeof(int32_t);
-
-	iores = dev_request_mem_resource(dev, 0);
-	if (IS_ERR(iores))
-		return PTR_ERR(iores);
-	chip->base = IOMEM(iores->start);
-	chip->gc.ops = &digic_gpio_ops;
-	chip->gc.base = 0;
-
-	chip->gc.dev = dev;
-
-	ret = gpiochip_add(&chip->gc);
-	if (ret) {
-		dev_err(dev, "couldn't add gpiochip, ret = %d\n", ret);
-		goto err;
-	}
-
-	dev_info(dev, "probed gpiochip%d with base %d\n",
-			dev->id, chip->gc.base);
-
-	return 0;
-
-err:
-	kfree(chip);
-
-	return ret;
-}
-
-static __maybe_unused struct of_device_id digic_gpio_dt_ids[] = {
-	{
-		.compatible = "canon,digic-gpio",
-	}, {
-		/* sentinel */
-	}
-};
-MODULE_DEVICE_TABLE(of, digic_gpio_dt_ids);
-
-static struct driver digic_gpio_driver = {
-	.name = "digic-gpio",
-	.probe = digic_gpio_probe,
-	.of_compatible = DRV_OF_COMPAT(digic_gpio_dt_ids),
-};
-
-coredevice_platform_driver(digic_gpio_driver);
diff --git a/drivers/serial/Kconfig b/drivers/serial/Kconfig
index ce2655b84c..42cb13f471 100644
--- a/drivers/serial/Kconfig
+++ b/drivers/serial/Kconfig
@@ -129,10 +129,6 @@ config DRIVER_SERIAL_CADENCE
 	help
 	  Say Y here if you have a Cadence serial IP core.
 
-config DRIVER_SERIAL_DIGIC
-	bool "Canon DIGIC serial driver"
-	depends on ARCH_DIGIC
-
 config DRIVER_SERIAL_LPUART
 	depends on ARCH_VF610
 	default y
diff --git a/drivers/serial/Makefile b/drivers/serial/Makefile
index d83ff8c351..5d9bf62ec8 100644
--- a/drivers/serial/Makefile
+++ b/drivers/serial/Makefile
@@ -18,7 +18,6 @@ obj-$(CONFIG_DRIVER_SERIAL_OMAP4_USBBOOT)	+= serial_omap4_usbboot.o
 obj-$(CONFIG_DRIVER_SERIAL_AUART)		+= serial_auart.o
 obj-$(CONFIG_DRIVER_SERIAL_CADENCE)		+= serial_cadence.o
 obj-$(CONFIG_DRIVER_SERIAL_EFI_STDIO)		+= efi-stdio.o
-obj-$(CONFIG_DRIVER_SERIAL_DIGIC)		+= serial_digic.o
 obj-$(CONFIG_DRIVER_SERIAL_LPUART)		+= serial_lpuart.o
 obj-$(CONFIG_DRIVER_SERIAL_LPUART32)		+= serial_lpuart32.o
 obj-$(CONFIG_VIRTIO_CONSOLE)			+= virtio_console.o
diff --git a/drivers/serial/serial_digic.c b/drivers/serial/serial_digic.c
deleted file mode 100644
index 48e9cd3248..0000000000
--- a/drivers/serial/serial_digic.c
+++ /dev/null
@@ -1,127 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-only
-/*
- * Copyright (C) 2013, 2014 Antony Pavlov <antonynpavlov@gmail.com>
- *
- * This file is part of barebox.
- */
-
-#include <common.h>
-#include <init.h>
-#include <malloc.h>
-#include <io.h>
-
-#include <mach/digic/uart.h>
-
-/*
- * This driver is based on the "Serial terminal" docs here:
- *  http://magiclantern.wikia.com/wiki/Register_Map#Misc_Registers
- *
- * See also disassembler output for Canon A1100IS firmware
- * (version a1100_100c):
- *   * a outc-like function can be found at address 0xffff18f0;
- *   * a getc-like function can be found at address 0xffff192c.
- */
-
-static inline uint32_t digic_serial_readl(struct console_device *cdev,
-						uint32_t offset)
-{
-	void __iomem *base = cdev->dev->priv;
-
-	return readl(base + offset);
-}
-
-static inline void digic_serial_writel(struct console_device *cdev,
-					uint32_t value, uint32_t offset)
-{
-	void __iomem *base = cdev->dev->priv;
-
-	writel(value, base + offset);
-}
-
-static int digic_serial_setbaudrate(struct console_device *cdev, int baudrate)
-{
-	/* I don't know how to setup baudrate :( */
-
-	return 0;
-}
-
-static void digic_serial_putc(struct console_device *cdev, char c)
-{
-	uint32_t status;
-
-	do {
-		status = digic_serial_readl(cdev, DIGIC_UART_ST);
-	} while (!(status & DIGIC_UART_ST_TX_RDY));
-
-	digic_serial_writel(cdev, 0x06, DIGIC_UART_ST);
-	digic_serial_writel(cdev, c, DIGIC_UART_TX);
-}
-
-static int digic_serial_getc(struct console_device *cdev)
-{
-	uint32_t status;
-
-	do {
-		status = digic_serial_readl(cdev, DIGIC_UART_ST);
-	} while (!(status & DIGIC_UART_ST_RX_RDY));
-
-	digic_serial_writel(cdev, 0x01, DIGIC_UART_ST);
-
-	return digic_serial_readl(cdev, DIGIC_UART_RX);
-}
-
-static int digic_serial_tstc(struct console_device *cdev)
-{
-	uint32_t status = digic_serial_readl(cdev, DIGIC_UART_ST);
-
-	return ((status & DIGIC_UART_ST_RX_RDY) != 0);
-
-	/*
-	 * Canon folks use additional check, something like this:
-	 *
-	 *	if (digic_serial_readl(cdev, DIGIC_UART_ST) & 0x38) {
-	 *		digic_serial_writel(cdev, 0x38, DIGIC_UART_ST);
-	 *		return 0;
-	 *	}
-	 *
-	 * But I know nothing about these magic bits in the status register...
-	 *
-	*/
-}
-
-static int digic_serial_probe(struct device *dev)
-{
-	struct resource *iores;
-	struct console_device *cdev;
-
-	cdev = xzalloc(sizeof(struct console_device));
-	iores = dev_request_mem_resource(dev, 0);
-	if (IS_ERR(iores))
-		return PTR_ERR(iores);
-	dev->priv = IOMEM(iores->start);
-	cdev->dev = dev;
-	cdev->tstc = &digic_serial_tstc;
-	cdev->putc = &digic_serial_putc;
-	cdev->getc = &digic_serial_getc;
-	cdev->setbrg = &digic_serial_setbaudrate;
-
-	console_register(cdev);
-
-	return 0;
-}
-
-static __maybe_unused struct of_device_id digic_serial_dt_ids[] = {
-	{
-		.compatible = "canon,digic-uart",
-	}, {
-		/* sentinel */
-	}
-};
-MODULE_DEVICE_TABLE(of, digic_serial_dt_ids);
-
-static struct driver digic_serial_driver = {
-	.name  = "digic-uart",
-	.probe = digic_serial_probe,
-	.of_compatible = DRV_OF_COMPAT(digic_serial_dt_ids),
-};
-console_platform_driver(digic_serial_driver);


