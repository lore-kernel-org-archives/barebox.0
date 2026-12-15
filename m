Delivery-date: Tue, 15 Dec 2026 15:13:57 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdTHx-002Eyy-2M
	for lore@lore.pengutronix.de;
	Tue, 15 Dec 2026 15:13:57 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 2E8C6201A7F
	for <lore@pengutronix.de>; Tue, 15 Dec 2026 15:13:57 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=He6tY5AK;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="z+GOx+g/";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797344037;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=AKahOykiU16s9VCUrGAv2c+8jZL0sSMJEkL4ljh7DoU=;
	b=JHQ1CCcPxFJgEG1lywcJA2IqGdR6oQ1JCSyCNkNQmXsRE7F/KfN8DjtMn/DDP7lvqPSpFz
	Fqd4l47QXwxPFo4rKUuiUUGF19a+qwLypjL9O3ylT5f6WJz4Eb0Kq0WlKo/ga+NJIY5ktm
	w6fncB+FKOMQ3Ujekk9P3cI69R11LSeLkTQxn6RG1CXWzuisQromAair6BG4olBZlPyppW
	J21b70Zqe0Vog5X9FwFgO6fKYwz4HgS8aS1u6HUryZSEY7vBsX0Y3nLzdEogkNzG0lLVSY
	vlXzfP9it3mvFM9t0MoJDGtG2+ID1gLVLeHtdPUnAHZjdGZ2Gyf1jafOTHNxZw==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=He6tY5AK;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="z+GOx+g/";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797344037; a=rsa-sha256;
	cv=none;
	b=XrKZIqLk+1GiAWNZgh9QJQMC942Y3CDfP+iiGY6vKgliSfwy+9gtWsTmxJuaGdRVmRUnFS
	s3ijhlzhl8kzoMBRJNUz1AX9WPVS9vTPtorMuMqdG1p156Q1naxFz1WIujWdnMpFWrJ8B0
	wn+xxpK8MBA8NCkRTIBGDs8TDVPiphH0iVaMBOTSRb/w5RZd4lqb6Rt3Iow3ag7O4lE8Je
	5lt28IOaw1jrYEkJR6Rp59dW+Ym9h1tO9kJsu2mEspMVVUOAbnQV/VkNY2G1mwHe9/rve6
	SnL25BeMGgi17wqaJt12C09J9fjC35K9ez/jRpPM2z35W+U87zB4BLYO2MuLeQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AKahOykiU16s9VCUrGAv2c+8jZL0sSMJEkL4ljh7DoU=; b=He6tY5AK9ZIG5+
	Gd6KLlTWQDxYYdM1ezUwQf1ZlVWdhHDPrkYPercqbFfFkYHhIxLjucCQO/ihTFNBleL8b+CAnzocy
	ZrIsnZIU6blBLAQ23ZXbT0wWbb6UTKmIiOSJSTvenzVjUOEB5FSrY8/d0T74TG2C1koXtZiZScwZd
	Fc1ujUIbjdobDp1O9vwpauGZ/EhbV2FxjbFNmJNnArWhcFu6de58S7ORh7QYcjilOrAiHLQaluPCH
	n1b3+1BOVr2zvMEk7BUjNBnYS0+2C6McDDW4HoXElzBzmuhkvMY4diJ0u5hxatpxlyTvj8NZY6slO
	FKwhMg3fs+YG5CNyZchw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTEu-0000000Amio-2Dfz;
	Tue, 15 Dec 2026 14:10:48 +0000
Received: from mail-lj1-x233.google.com ([2a00:1450:4864:20::233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTEr-0000000AmhC-1ZtW
	for barebox@lists.infradead.org;
	Tue, 15 Dec 2026 14:10:47 +0000
Received: by mail-lj1-x233.google.com with SMTP id 38308e7fff4ca-3ace304021eso7748941fa.2
        for <barebox@lists.infradead.org>; Tue, 15 Dec 2026 06:10:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343843; x=1797948643; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AKahOykiU16s9VCUrGAv2c+8jZL0sSMJEkL4ljh7DoU=;
        b=z+GOx+g/CGejlZ7Ck+dlN+z1I77hkkd+we7VeVABdNQRmWWs+BmhsNM+fIZitMu8SR
         qU77r5z+bW3vdbsgqXTQtTvbEW5k/5Ul2tWVuJAOOxwB3f/7qpPPDpGMrUgLthcUal6c
         3z+qU/XnZUIJwByfInYqe4ps1DH0nndUTdcE/MTXJDUi5dzbmnAiYsJ7JJLUkzDNc8fn
         mA1cciKVB+oO/uaLlLCtSOLN1IvKkSCw1zPMQxrQvUsB6O1BTzzjAStH3EsS/Eg4SNxf
         fqgV0OJJrqIxJMN/PGi7ywkU6tIbVdjRFgSzOXy0+liSCXze2ebZpD94ZIeMDlI/P2YO
         SBvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343843; x=1797948643;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AKahOykiU16s9VCUrGAv2c+8jZL0sSMJEkL4ljh7DoU=;
        b=pWHf9YXsOpMHHmChglujg9VGrVIgOiL7NO+S6I/KxO39tYPqv1xOq9dI4tgBTDMJj3
         e6s/6kyadMyO+JYdEPV3Dgp5PhcduLZs6V1rJXlbxtoR2QpUHIhtK+ErGGfmmaGju9Mh
         2DdOq8ZyM+B4sNjYqHjY7A4eqUfyCzW+zAgEy4QJcrL+/i1rnXv1nmavQnLq9ACd8aEg
         DicCkc4fRkzavNUyF0PCSVVm1iAH6a3sybD1ALyGoJP9tl+KwF9qzcqFlEQ0UX95DfoS
         Cm7iIfyqO+4JFJWlq+POUchWy24+GC04gNQmcmf3CA9G/RudSlIyXYth7B0+Xg2PyzhR
         ZHIQ==
X-Gm-Message-State: AB4q+uHZmQUFrC3301ADY47f15SEYvVyCWnfRplCMrzWL/UciCxqw+Ad
	9hIFb1RnBr+MkYFGCnpKnnndxVWKZUiMtTyB9eeu1/pWID6O4VOz7L3izRxvkOmr
X-Gm-Gg: AZFdTZfsrjNhtj918mA96D1dycedYDDiaCI6OWhaFH2mi/G67A74vSR5NYgTZZ8hWne
	FKJ+ETN5F4TOkoXBmZI96Kg76C6wCv18j/WrT6oVMRYp/ejXrOkfAiv25UKEVdxgY4eCwbMHsR4
	Zr7NatSqQDKexnfFazLwG5Xl0IaJ9pmEpQvOkGfjP/Da7zlWUj3R2XyatomZVUWJ+iJzyM1INOR
	L1Rd1ULRitTVZLh/p+SMzVJiw0W4JvXsiBFWQaD8ZBAgRvYQ4z83EZInSSbD9d2DLwR7qWC0Bjh
	n6vSzcsyT4qnyF+2aYeXUNVRvPJH38IivwLlitX57YlvXdLU5y6YHvHUTp+tFbLIntsmC3Ylfrs
	j/QPLPq+X6sYr2B2rkL1gqfzCm7da2CNC0BNtfqi50gEPgGWsQ+kXgy6R71yBjViGm+FLrd1pXT
	PF1r5H6qw3+FhDhpIqmGBFDWL8VnAZISe2tuVnqYALS8zaKgV549RZP/i9LF9Ar3Ush2T/dHTjC
	p4VjHyNdZk6blJJipTzypE+VezPXyZMKg0eXfxScLw65g2cpuRMIB5dzGSTfvDKnIjQI2k/XBTl
	TOwCsgGoa17puT5vvN+6gJ6nTyDwPJ7Az9T1d8vR04QodjC9ykNqXGHqhVdecusTLCdtp8nwgYk
	NXmuDhohDlX8A+Eg=
X-Received: by 2002:a05:651c:b28:b0:3ac:45df:83d0 with SMTP id 38308e7fff4ca-3b871ce8930mr9904861fa.2.1797343842700;
        Tue, 15 Dec 2026 06:10:42 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b8d9d7db71sm4601801fa.9.2026.12.15.06.10.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:10:42 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 01/17] doc: remove documentation for removed boards and architectures
Date: Tue, 15 Dec 2026 17:10:20 +0300
Message-ID: <20261215141036.2225194-2-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215141036.2225194-1-eagle.alexander923@gmail.com>
References: <20261215141036.2225194-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_061045_448519_BE80942D 
X-CRM114-Status: GOOD (  12.30  )
X-Spam-Score: -1.8 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  These board documentation pages describe boards that no longer
    exist in the tree, because the corresponding board support has been removed:
    - davinci.rst: virt2real board, ARCH_DAVINCI removed 6f93d4c8a8 - digic.rst:
    Canon PowerShot A1100, ARCH_CANON_A1100 removed 95484f3b88 - uemd.rst: MB
    77.07, ARCH_UEMD removed a2993bc65e - cirrus-log [...] 
 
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
                             [2a00:1450:4864:20:0:0:0:233 listed in]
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
                             [URI: virt2real.com]
                             [URI: kalrayinc.com]
                             [URI: virt2real.ru]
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
X-Rspamd-Queue-Id: 2E8C6201A7F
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::233:received];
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
X-Stat-Signature: wccu4hjkqtenj6g4cc41hhbnszi376wd

These board documentation pages describe boards that no longer exist in the
tree, because the corresponding board support has been removed:

  - davinci.rst: virt2real board, ARCH_DAVINCI removed 6f93d4c8a8
  - digic.rst: Canon PowerShot A1100, ARCH_CANON_A1100 removed 95484f3b88
  - uemd.rst: MB 77.07, ARCH_UEMD removed a2993bc65e
  - cirrus-logic.rst and edb9xxx/: ARCH_EP93XX removed 0900665e01
  - kvx/kalray-k200.rst: ARCH_KVX removed 4df5e968b5

The pages are picked up automatically by the "boards/*" glob in
Documentation/boards.rst, so they currently advertise boards that cannot be
built anymore. Drop them along with their empty subdirectories.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 Documentation/boards/davinci.rst         | 53 ------------------------
 Documentation/boards/digic.rst           | 16 -------
 Documentation/boards/kvx/kalray-k200.rst | 11 -----
 Documentation/boards/uemd.rst            | 40 ------------------
 4 files changed, 120 deletions(-)
 delete mode 100644 Documentation/boards/davinci.rst
 delete mode 100644 Documentation/boards/digic.rst
 delete mode 100644 Documentation/boards/kvx/kalray-k200.rst
 delete mode 100644 Documentation/boards/uemd.rst

diff --git a/Documentation/boards/davinci.rst b/Documentation/boards/davinci.rst
deleted file mode 100644
index 588cc483b0..0000000000
--- a/Documentation/boards/davinci.rst
+++ /dev/null
@@ -1,53 +0,0 @@
-TI Davinci
-==========
-
-virt2real
----------
-
-virt2real is a miniature board for creation of WiFi
-or Internet controllable smart devices.
-
-The board has
-
-  * TI DaVinci DM365 running at 300 MHz;
-  * 128 MiB DDR2 SDRAM;
-  * 256 MiB NAND Flash Memory;
-  * 2 x UART serial interfaces;
-  * 1 x Ethernet interface (Micrel KS8851);
-  * 1 x USB interface;
-  * microSD card slot.
-
-The board uses U-Boot as bootloader.
-
-
-Running barebox
-^^^^^^^^^^^^^^^
-
-  1. Connect to the board's UART0 (115200 8N1);
-     Use J2.2 (GND), J2.4 (UART0_TXD), J2.6 (UART0_RXD) pins.
-
-  2. Turn board's power on;
-
-  3. Wait for ``Hit any key to stop autoboot`` prompt and press the space key.
-
-  4. Upload ``barebox.bin`` via Ymodem
-
-.. code-block:: none
-
-    virt2real ># loady
-..
-
-  5. Run barebox
-
-.. code-block:: none
-
-    virt2real ># go 0x82000000
-..
-
-
-Links
-^^^^^
-
-  * http://virt2real.com/
-  * http://wiki.virt2real.ru/
-  * https://github.com/virt2real
diff --git a/Documentation/boards/digic.rst b/Documentation/boards/digic.rst
deleted file mode 100644
index e2c49b6514..0000000000
--- a/Documentation/boards/digic.rst
+++ /dev/null
@@ -1,16 +0,0 @@
-Canon DIGIC
-===========
-
-Canon PowerShot A1100 IS
-------------------------
-
-Running barebox on QEMU
-^^^^^^^^^^^^^^^^^^^^^^^
-
-QEMU supports Canon A1100 camera emulation since version 2.0.
-
-Usage::
-
-  $ qemu-system-arm -M canon-a1100 \
-      -nographic -monitor null -serial stdio \
-      -bios barebox.canon-a1100.bin
diff --git a/Documentation/boards/kvx/kalray-k200.rst b/Documentation/boards/kvx/kalray-k200.rst
deleted file mode 100644
index 2757d7649b..0000000000
--- a/Documentation/boards/kvx/kalray-k200.rst
+++ /dev/null
@@ -1,11 +0,0 @@
-Kalray K200
-===========
-
-This board is based on an MPPA3-80 SoC. The board is shipped with:
-
-  - 128MiB NOR flash Memory
-  - 8GiB DDR4 SDRAM
-  - 2 x 100G Ethernet controllers supporting 8 x 1G, 10 and 25G
-  - PCIe GEN4 X16 port
-
-See https://www.kalrayinc.com/portfolio/boards/ for more information.
diff --git a/Documentation/boards/uemd.rst b/Documentation/boards/uemd.rst
deleted file mode 100644
index 5f94e3d225..0000000000
--- a/Documentation/boards/uemd.rst
+++ /dev/null
@@ -1,40 +0,0 @@
-UEMD
-====
-
-MB 77.07
---------
-
-MB 77.07 board uses MBOOT as bootloader.
-MBOOT is a U-Boot clone with reduced functionality.
-See https://github.com/RC-MODULE/mboot for details.
-
-Running barebox
-^^^^^^^^^^^^^^^
-
-  1. Connect to the board's UART (38400 8N1);
-
-  2. Turn board's power on;
-
-  3. Wait for the ``Hit any key (in 2 sec) to skip autoload...`` prompt and press the space key;
-
-  4. Compile ``zbarebox.bin`` image and upload it to the board via tftp
-
-.. code-block:: none
-
-  MBOOT # tftpboot zbarebox.bin
-  greth: greth_halt
-  TFTP Using GRETH_10/100 device
-  TFTP params: server 192.168.0.1 our_ip 192.168.0.7
-  TFTP params: filename 'zbarebox.bin' load_address 0x40100000
-  TFTP Loading: ################
-  TFTP done
-
-..
-
-  5. Run barebox
-
-.. code-block:: none
-
-  MBOOT # go 0x40100000
-
-..


