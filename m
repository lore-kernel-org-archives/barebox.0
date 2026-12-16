Delivery-date: Wed, 16 Dec 2026 10:11:15 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdl2Z-002VOs-1P
	for lore@lore.pengutronix.de;
	Wed, 16 Dec 2026 10:11:15 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id BDE7E200F7A
	for <lore@pengutronix.de>; Wed, 16 Dec 2026 10:11:14 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=oXL9Sp5V;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ybrjXMHA;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797412275;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=pCyHht3Dk+AvaRMBVZwbovsqubZlSPIoh7YDaSt1yiI=;
	b=HuphRgLQRB6xyGIpfOgUo+vCUNYeElI5k6c63xbNyclm8whQ5Msni2/XVdxlFkmPp8HrFV
	5UFs5gCn4/V00pL/1rbylWmrN7fopZzx/X48pohorxZgNl4TRME29Cpb+pmEZJczhVD8Vj
	LaM1mEmJx4xEgHVhtqq9fLDu79nSYG4gwg9Ki2l3R5ZkmYueGe+gye1ekPH0xgYnGb63Ca
	NfO/RWlTnFz6eWbiDtFMHFCtu79xKk8d5e7Bnkm7f1SAYQgJYrIuNg6aK2NKiwBIfxLV+l
	lKeB+GS7QWxlgHVfgcgA1ClNR8VEwr3qsKzuR1EDDdk3LvzoMqsM3lYm2FvaOA==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=oXL9Sp5V;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ybrjXMHA;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797412275; a=rsa-sha256;
	cv=none;
	b=SqPX0biWwBSKOk/ZrqtFiBXdfAdclWTbDztS8ixzzeat2MaZ47oZf/IyttumuT6spMRmh4
	CLhydqxWeXpRNqD/9+Y4sV+h+pso2YFrje22ilXcOKA7XpJI6Kc68+zaS8z6GnEq+3ljf9
	jNjzrHkeEjaFz7LQuYiKTDP06NEnOIGtX+s+Jcu7Y2+JIKoHokn91/tMM4AM/kag1Tk09x
	hQKx2EupHVKbXN+rDOrNT00qde3UxRLuvBZ1O+Mrl7O7lzcRnAln+G3x4sB6+NG9XtfLj0
	AOcESporh2UxPCE4K5C4D/lvFOUxdM0xN0nPVsn1sGcxZuMH488HfhOdRK2GOA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pCyHht3Dk+AvaRMBVZwbovsqubZlSPIoh7YDaSt1yiI=; b=oXL9Sp5Vzv//DC
	6onHdLA+gcBpjHVBVviAofxup2ogA5F5IDPWnfqHRNrzXryczkrn6YKMvQNvpvZhjA2+xILbafeqa
	nGfKolp6dqBhDfOj+Bu0VqcWfsQQTP3LTJd6cRGpeRkncxv/RZI4LWoqMyFJIzmYYOVDTdEWVU762
	g0LslOku7bUwgVr14h3t0/t2HurfMhpvIEtN2h7yokUgUa8vUDuvc4YDOXaFAgaNfGj2qP9zL7ujc
	eWX4i6WHOH3kzdR0lyaJUMzw+5A6V6CmCA+CAecEDZQf0/iRC1SBIldG16N1543/xV3cITXpIfSH6
	7bDwAZB48N/0Jixj9a3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkbS-0000000Cz4f-12Y4;
	Wed, 16 Dec 2026 08:43:14 +0000
Received: from mail-lj1-x236.google.com ([2a00:1450:4864:20::236])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkbQ-0000000Cz2u-1YzE
	for barebox@lists.infradead.org;
	Wed, 16 Dec 2026 08:43:13 +0000
Received: by mail-lj1-x236.google.com with SMTP id 38308e7fff4ca-3aff2ab0808so15413021fa.0
        for <barebox@lists.infradead.org>; Wed, 16 Dec 2026 00:43:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797410590; x=1798015390; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pCyHht3Dk+AvaRMBVZwbovsqubZlSPIoh7YDaSt1yiI=;
        b=ybrjXMHAYvAZEdH+xzFxYwM+nTS3guSesH6iehWNhYSa9IcdiNBOKQYqjPUGoh4uWd
         HhzooOWrFjfcXuZHzMUr3HMYkx9K8pDybxWDUuOF9UNhiOqGCsPnigNZ19n/a3DqlsMx
         44J3Rp4XFLUPQT5v5RT8fUKzunZYlpll2XY+jO4oro6X8Bh5vOqB52/B6XEu/xybi+uT
         3uQWkBbXe6rducbpvavCla0uaCalj0qkg9mh+Jk5WM4HAsY2AcaVAzWbdz28BtmJ7DGT
         1C+E46w/vQ0HcWgUMgjRIjnikx7K96+c5ouy4oXfubt38nk6gT4FZMaAxWA+wi4Cl6Kf
         wT8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797410590; x=1798015390;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pCyHht3Dk+AvaRMBVZwbovsqubZlSPIoh7YDaSt1yiI=;
        b=d5Nh3bbn+eOpBCr7srHnR6KJT1LYL3RbhTKEL7sPtnh5Inia4KrYpAid4I6RdtJcam
         mu00XnFp9QcdtjyXaw9B9ZABkPintyHfqw3m4l4EDya0raDtrEO57UIavmOcKiuGLkXn
         Wtxrs12OGEUf8N2VUu/dEVZzAZXftN6TPE86DGre9DQxBio6f6HbeNbq5ZeGoEFKJvz1
         vveUrcXnUKTJJOPWNcpYcV4+coN1eaz6h4nKhmyd00nk7rHOotzeKLGNtooe0pB0saKN
         z/1qptaPNju6aBU/YkxbUYZyido5NCqAa9e7B0KfGfNd28QrCYIgoy4ajDlXv5CSU00p
         wZMw==
X-Gm-Message-State: AB4q+uEBx1SZBrAjFhGI3FnBSzvX0RVwx9fczH1NqDjETnVzd0S+O0Yo
	nGHpEHolaKjU7+dtD6mDyLB0Hd0x+QEdon7Wdi9VCmxGFc1iaMwMq6qQqEE+syCn
X-Gm-Gg: AZFdTZfk+TeuJQT8Zexg3q6nrQ2xYmPrfXBSn68XHU5Egrd87HVrK34JxZdlI8/3jLU
	1GDugII5u/sCvayl5UuoVSOFZa6o7LsXFlv+w5mBsX1iqjaz2yVNVEGLOy1yy3aEmw0GFLv87PE
	+ltypFSsEavJ/NmqrwLvGTp1r4l44PdD365Uf+AtexevUrzFsvsj+qO8i01YtfMWUneXXmn0BxA
	HmoY9xotjpREyPER+GyIut2jgANopI/b3F6nQv/IjbAmx0/s+53sSMVJSps1mmRbrPi78WwVCw/
	wqQFkaOZ1+/nlC/ZbvKUeW53+yOfa4VbsuADVm3zhd8pOPVX0FMfBxCWhI1rNJoPiPK8GRT0rQc
	k6uYz/eMEHmDPlAeiaip4hpZa19xJAfNfEVpiAKqVwBW+L+r6WDyghOUVnzw5Rm2NCqxXexanjT
	0AaPZ2d5B5eNGmhvW+6UjWfo6Jm+VJy5pfxiv9zm8bIN2lDFQ0F9kqtnasc88GZ5kzIfW+75eeN
	GBRVfVPR1FCWov+HaPSuCjEl92Q6XAKy8r4KtX+nBjpxzA7gehjiB2m4jffxnryBrMdajb+N/93
	dPM0W7PbcVXFEdYS9/9K2KTX4CP+4RRxEavniRrFhyHtZ4YA8F+rF8WAUSMGbTk52JCuy4dbSJZ
	DJQAbwxtHaYczubRUZO6HyAqNveoxyYX4i3A7
X-Received: by 2002:a05:651c:158b:b0:3b3:b231:b05d with SMTP id 38308e7fff4ca-3b9c6403e66mr6497421fa.1.1797410590062;
        Wed, 16 Dec 2026 00:43:10 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de894da8sm4608811fa.21.2026.12.16.00.43.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:43:09 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 1/4] of: move BUILTIN_DTB and BUILTIN_DTB_NAME to the common Kconfig
Date: Wed, 16 Dec 2026 11:42:58 +0300
Message-ID: <20261216084301.3677911-2-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216084301.3677911-1-eagle.alexander923@gmail.com>
References: <20261216084301.3677911-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_004312_451128_3EE0E00A 
X-CRM114-Status: GOOD (  15.65  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Both symbols are duplicated verbatim in arch/mips/Kconfig
   and arch/openrisc/Kconfig, and nothing in either one is architecture specific:
    the blob is embedded through the generic __dtb_start/__dtb_end [...] 
 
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
                             [2a00:1450:4864:20:0:0:0:236 listed in]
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
X-Rspamd-Queue-Id: BDE7E200F7A
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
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
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	MIME_TRACE(0.00)[0:+];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FREEMAIL_FROM(0.00)[gmail.com];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	FORGED_SENDER_MAILLIST(0.00)[];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	TAGGED_RCPT(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::236:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Stat-Signature: djh78eqn893gtxofcodf854udxiw3kfr

Both symbols are duplicated verbatim in arch/mips/Kconfig and
arch/openrisc/Kconfig, and nothing in either one is architecture
specific: the blob is embedded through the generic __dtb_start/__dtb_end
section and the build rule lives in scripts/Makefile.dtbs.

Move them next to OFDEVICE in drivers/of/Kconfig, so a new architecture
does not have to copy them again. No functional change.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/mips/Kconfig     |  8 --------
 arch/openrisc/Kconfig |  8 --------
 drivers/of/Kconfig    | 17 +++++++++++++++++
 3 files changed, 17 insertions(+), 16 deletions(-)

diff --git a/arch/mips/Kconfig b/arch/mips/Kconfig
index 5aa10fb6a2..499ca5a023 100644
--- a/arch/mips/Kconfig
+++ b/arch/mips/Kconfig
@@ -65,14 +65,6 @@ config MIPS_RELOCATION_TABLE_SIZE
 
 	  If unsure, leave at the default value.
 
-config BUILTIN_DTB
-	bool "link a DTB into the barebox image"
-	depends on OFTREE
-
-config BUILTIN_DTB_NAME
-	string "DTB to build into the barebox image"
-	depends on BUILTIN_DTB
-
 choice
 	prompt "System type"
 	default MACH_MIPS_MALTA
diff --git a/arch/openrisc/Kconfig b/arch/openrisc/Kconfig
index c81be0aa80..8447e953be 100644
--- a/arch/openrisc/Kconfig
+++ b/arch/openrisc/Kconfig
@@ -21,10 +21,2 @@ config ARCH_TEXT_BASE
 
-config BUILTIN_DTB
-	bool "link a DTB into the barebox image"
-	depends on OFTREE
-
-config BUILTIN_DTB_NAME
-	string "DTB to build into the barebox image"
-	depends on BUILTIN_DTB
-
 choice
diff --git a/drivers/of/Kconfig b/drivers/of/Kconfig
index b48c7c192d..d00db7bcc2 100644
--- a/drivers/of/Kconfig
+++ b/drivers/of/Kconfig
@@ -31,6 +31,23 @@ config OFDEVICE
 	select DTC
 	bool "Enable probing of devices from the devicetree"
 
+config BUILTIN_DTB
+	bool "link a DTB into the barebox image"
+	depends on OFTREE
+	help
+	  Build a device tree blob into the barebox image and hand it to the
+	  kernel on boot. The blob is looked up by name at build time, see
+	  BUILTIN_DTB_NAME. This is useful on boards whose device tree is not
+	  passed in by the preceding boot stage, so that barebox and Linux can
+	  boot from the same image without an external DTB file.
+
+config BUILTIN_DTB_NAME
+	string "DTB to build into the barebox image"
+	depends on BUILTIN_DTB
+	help
+	  Name of the device tree to build into the image, without the .dtb
+	  suffix. The blob is taken from the architecture's dts directory.
+
 config FEATURE_CONTROLLER_FIXUP
 	bool "Fix up DT nodes gated by feature controller"
 	depends on FEATURE_CONTROLLER
-- 
2.56.1



