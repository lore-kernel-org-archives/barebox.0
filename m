Delivery-date: Thu, 10 Dec 2026 18:12:47 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xbhhH-000akI-1y
	for lore@lore.pengutronix.de;
	Thu, 10 Dec 2026 18:12:47 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 09EC2202860
	for <lore@pengutronix.de>; Thu, 10 Dec 2026 18:12:43 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=X4mvB0R1;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MAbttpB6;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796922763;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=mjTyxzZHTRCoXW/3D8JxU7FGJpQaNHBX9wB86RO79m8=;
	b=gzDu0qGAuHLzUxhtkvDagp1em7vHMI69z1wAJTBeL6QPn3zvxv6uhhTBPcTy3jf43vxO3C
	DB3hsRjQCSGQarnywEHXdw42ZIsOL+GweBfwItHn9D7uSaYdnuN4Dmbl6qBq/mi11PtGJ4
	SuRjmHcvWeE5mfmBr8G7m/B5nalK9tSSaTFHc3IxLoAu+blvhQPW7JKWngS85v9MBQeQHs
	Hx4sUjDqxOUaR7oHeUydDAOuhNlQThAKjKVs+oVa4KLtNRLAWTOh2kA8bvwlsCp6qe6Bvf
	vhwiAOgasia41jEoGFGAh9imTpipuorO5BF9PPZPI/uDpMkP48ZYt43Hx7sU7g==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=X4mvB0R1;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MAbttpB6;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796922763; a=rsa-sha256;
	cv=none;
	b=CLQDCrxRgBaUtdzni8rE7lmTgDM0g4jn5ob+3tS9gf3Mp00YyUsjqHrRVYUdiM8oVLkGRV
	mIFlRO0MCvdje/AiqdypVPLL4Z/XU3LA4DueXynzq1MahlHTClou92dVPdYmpRq8wb5iXn
	WW1H//NKo2JpqclofMVVGagtsL9vJDb5n/DE4lsRny440TmF/1+0CjQijdEfKk0Ich/HUZ
	eU439t2tX/uL6Vdpm19bKrXz92kgPqTpwb8Ye7E4fuhLkUhnFPb+U8DG423TgcBc2ooSbB
	wBV9SSUM9GsbaRO3MJ4p/9VOlfnIVfBXEjF3r4JbcmyYDwH5LWrxYMvE+MJd8w==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mjTyxzZHTRCoXW/3D8JxU7FGJpQaNHBX9wB86RO79m8=; b=X4mvB0R1vwEXpc
	ap76afK6IVkvlE68gfRiHGlyk5fzPQ/JMgWMI4imgn7uZiBmF/lW/jt3L4fm+KVCrK7ez29C3CY2b
	VFPkUhspPFl+3EZ41uPxoPzhSHBTYTZucEHyCFZ4vR66ZF/kJEipPfoHjCN+ntIOc0oG8LOBKEpIr
	1+Cn2npA68+0/1QsYwZiqRD6vSk+uK6tKer/RQ5EbNway2l3/y09b7LBjf/+wqjq6qcxMDc0pVLaQ
	7XgmNdr1HBrVrrCdgETDGIWlBT7fXDtNlhGBqtVtcE8Ds0scGR2rxP++RQjUtYuV0+ZJ0a0x7/Wpc
	L1WXPET+n07zVxZMjgEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhgq-0000000G6AK-2Fyb;
	Thu, 10 Dec 2026 17:12:20 +0000
Received: from mail-lj1-x235.google.com ([2a00:1450:4864:20::235])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhgn-0000000G64M-1JxP
	for barebox@lists.infradead.org;
	Thu, 10 Dec 2026 17:12:18 +0000
Received: by mail-lj1-x235.google.com with SMTP id 38308e7fff4ca-3b0310a1be0so566741fa.0
        for <barebox@lists.infradead.org>; Thu, 10 Dec 2026 09:12:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796922735; x=1797527535; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mjTyxzZHTRCoXW/3D8JxU7FGJpQaNHBX9wB86RO79m8=;
        b=MAbttpB6zrGsYUY6LPs16u9YCZiscFoBG/2mkMcnbo5FObtK9+GWieey9u7CoAK3EC
         796AfgUTK4a23JpTBuofPuYPoijQVE0YejOmYjLhfN5cavsDNu0b/6ZfDxtxl4jQu4sp
         GZVpPxaZdzLwBOVp7Tj0BqCRq/FuCf0+uKLg+gFelunS/+c17WEnyDRldv/C4sg2f3fM
         SPwv5WToBidIz1BFFQaEbfOFuQ9CYvINuidCZk7Yos2FIG1/hhCNkmhmLjmyRMPRmI15
         lQTiQwCLm1nHlf8J9cFpzONkQekoj5nPvDYgFQ8x2b5ZcJE8WCwMsWwexJ+SfRQ4fETX
         s5SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922735; x=1797527535;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mjTyxzZHTRCoXW/3D8JxU7FGJpQaNHBX9wB86RO79m8=;
        b=LduBbgCykyORs+1dKj7fANWAXWrdaTB2dnChNvy52pUiJrnf7JqTehMWkTbA2Pc76Q
         XeDpvrSdlAxxSRMId8Fia7SHksHJ7fIu1gLPdfm6pJJyXXG5X+FlWgSq5c2e1V2nLqz3
         2SIeYvS0W9iV+/Ifhw3xQW116+7nkd6491igzaOTMjbHjZtNzslpV+Wu57eYNNc6mxYX
         RvdtqYXTsVvGDsHChtITQ1mLLPyTmhMRAisYi9+fkkY5ciAVi/Y1xMUsNFEuHxhywbiI
         UmA42xGhPfrmWZDi31nOPy4zV/KtrPBe5hCgQzqA8feDxFXV1NFQW+dl8C+eqcmCNd80
         6MJw==
X-Gm-Message-State: AB4q+uG07BCD5apvItVj9fefuT9Jc/71zZpJWg3ppuEQ1GKUqaFicXOH
	VkslmKyS4IffCwuPp7gLaI33JPf0Y6595w1IeWXwLN90CDkvzkkF4p+GeV4XV66g
X-Gm-Gg: AZFdTZcM13ntNTK6uHK8HDiC0ID9i57EGJNo4u3ZLQ2ipZEs+PLFx58arAe8zPyS/cZ
	v/ynCnBvlV8UDzXMGfMPMJClB1EoBoCQopxaZ3Z2CT0UrcZmr8mB2ctt97/rPzOzz0jWmYg1XBr
	iQo7wYWiurtbPzP1ipHLFcZ74Gd1G+YWgIVBW96nOyqKQkGe0ag5aMDtayyzSUYpH+TQp70flM8
	GokHH4IJI6NqIusaY5zb/arRUHgj9S/8yNY5UmbCJKagR8iLzEphjR1BzzbEf83IaSqRv+LouxF
	rNJTNJ7ZGvYwGIyMnzumf/T8+sVjvuYRLWbuRMk6OoHXZrM3PvHiSlr3z4PanztL3Xv30//0bDD
	dmh0LMBXSLMn6hpO1F9rHuzXkPOUmtyFq2TP5lM1DWQKVBfqUkYlyCz4Y222QNynJM2yEdIb/MX
	dIV0tae1sgIwNJTYgKB98rO/4bTELaec8K4vvxh8REbqybYER6arXsGkGt6NlKfPvE7I11WwDSg
	Dx6WkK3HhLNcG0TiDI+OXHZ7q0uytAvksYDhc087ivgNbZjGnclSxsZHXXSrlOEmkqa2FGWGCWG
	HT3EV5ImsEyPyY94mHmmM+QzXxA9oWMswg==
X-Received: by 2002:a05:651c:2105:b0:3b0:3495:c656 with SMTP id 38308e7fff4ca-3b04472b8f8mr14985421fa.5.1796922734957;
        Thu, 10 Dec 2026 09:12:14 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b2931dcd84sm234571fa.35.2026.12.10.09.12.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:12:14 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 09/10] Documentation: add board page for the Cirrus Logic CLEP7212
Date: Thu, 10 Dec 2026 20:11:56 +0300
Message-ID: <20261210171157.1073216-10-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210171157.1073216-1-eagle.alexander923@gmail.com>
References: <20261210171157.1073216-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_091217_372240_F0FE6970 
X-CRM114-Status: GOOD (  17.45  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Document the CLEP7212 board: the hardware it ships with, the
    device tree describing it, how to build it standalone and as part of the
   ARMv4T multi-image build and how the NOR flash is laid out and boo [...] 
 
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
                             [2a00:1450:4864:20:0:0:0:235 listed in]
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
X-Rspamd-Queue-Id: 09EC2202860
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::235:received];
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
X-Stat-Signature: sji3io4iamgpggyrdpfjgp357n486m6y

Document the CLEP7212 board: the hardware it ships with, the device
tree describing it, how to build it standalone and as part of the ARMv4T
multi-image build and how the NOR flash is laid out and booted from.

The page lives at the top level of Documentation/boards/, next to the
other single-board pages.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 Documentation/boards/clep7212.rst | 54 +++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 Documentation/boards/clep7212.rst

diff --git a/Documentation/boards/clep7212.rst b/Documentation/boards/clep7212.rst
new file mode 100644
index 0000000000..f265b9ee7a
--- /dev/null
+++ b/Documentation/boards/clep7212.rst
@@ -0,0 +1,54 @@
+.. SPDX-License-Identifier: GPL-2.0-or-later
+
+Cirrus Logic CLEP7212
+=====================
+
+The CLEP7212 is a single board computer based on the Cirrus Logic EP7212
+CPU, an ARM720T core. The board is shipped with:
+
+  * 32 MiB NOR type Flash Memory
+  * 32 MiB synchronous dynamic RAM at 0xc0000000
+  * a serial console on the first UART
+
+The board is described by the device tree at
+``arch/arm/dts/ep7212-clep7212.dts``, which uses the EP7209 SoC
+description from ``dts/src/arm/cirrus/ep7209.dtsi``.
+
+Building
+--------
+
+The board is built as part of the ARMv4T multi-image build, which also
+produces a barebox image for the Synertronixx scb9328 board:
+
+.. code-block:: sh
+
+  make ARCH=arm multi_v4_defconfig
+
+The resulting image is ``images/barebox-ep7212-clep7212.img``.
+
+Booting
+-------
+
+barebox is started from NOR flash, which is also where the first stage
+is executed from after reset. The lowlevel code initializes the memory
+controller and the SDRAM, optionally raises the CPU frequency to 90 MHz
+with ``CONFIG_CLPS711X_RAISE_CPUFREQ``, sets up the debug UART at 57600n8
+and then starts barebox from the beginning of the SDRAM.
+
+The device tree defines the following NOR partitions:
+
+============= ========== ===============
+Partition     Offset     Size
+============= ========== ===============
+``boot``      0x00000000 512 KiB
+``env``       0x00080000 256 KiB
+``kernel``    0x000c0000 3328 KiB
+``root``      0x00400000 remaining
+============= ========== ===============
+
+The partitions are taken from the device tree: barebox registers them
+on the ``nor0`` device, and passes the same layout on to the kernel. The
+environment is read from the ``env`` partition. The default environment
+contains a ``nor`` boot entry, which loads the kernel from the ``kernel``
+partition and passes ``root=/dev/mtdblock3``. The console is ``ttyCL0``
+at 57600n8.
-- 
2.56.1



