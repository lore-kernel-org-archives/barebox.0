Delivery-date: Wed, 16 Dec 2026 10:44:41 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdlYv-002W9W-0s
	for lore@lore.pengutronix.de;
	Wed, 16 Dec 2026 10:44:41 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 8A39A20210F
	for <lore@pengutronix.de>; Wed, 16 Dec 2026 10:44:40 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=oBJ4fwul;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=V6Je0pqe;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797414280;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=BEX65x7BtB8QdYFK1oFOr3K8K2XJyyor15qB1eGhxkM=;
	b=NuoeJ2dOsq+/7FGccQy0LhzBrL3K4vSFSlkuYeQWT/1IGxY9eZT4kZ8ytpusD3jvT1zLFN
	Smw/CuX+DRd0eryf15CHtr0cHQZS9whJXUdsRbdzMhzM8dwy8fTdCISIlqo/HLXUVoxvG2
	rg5NONbgv0mGXFY4sw4ySH1CjKhpQza+Zmd42V+fqw1frx1oHuUUah5w8F4eUxdE3YC2CU
	kUw4rXW/OxYvD3MAVtV4ojUBSu2crX+9b5Rg3dQ42DFbQ4nrjw/B9nQMvWOK3qWEfxSDro
	HxIEGnLTvPAEk4mkKsAY8N+sEyh0E53zvY3n6Nr9ZnVZ6VgR60kaQCU4Pd7faQ==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=oBJ4fwul;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=V6Je0pqe;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797414280; a=rsa-sha256;
	cv=none;
	b=OmNF1fhMw8Msssjyxlmpgb5Z/wWZtVJzt81iZqOlTgwRK2F7J8oLUxBWM20jYz+431KEec
	zmue2ZrmlTv5cBli9QlvjWPMav/HQ0Rw8YJyBQOhhAkV2s2U2LT/Z6pxQQdDe/cp4FrVaU
	7yYZa1QbWmlxs2DYAJSdn1Fq2wBKMHKaeLREYXtvY3jeR2ncbUsoqDGh/5mSiYZRNVymy4
	7ktlMOzb/WW601ozkOZH99cXJyGsbiIJvmF5J9wtxHmK9m5E7fDakH13/3fVHElpX/qGZG
	Su5Hm155ZMfBisTuIgjLdqVbqVTI6cVzldlMzPzlfsL7lxbMwtcGdUEjxdxuig==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=BEX65x7BtB8QdYFK1oFOr3K8K2XJyyor15qB1eGhxkM=; b=oBJ4fwulNRhRyqdBkUqP8AeY+8
	hiNOlQHazW6AKImVYmO32JcRiUVaNmMIgv11MijkWzEN2OjqtoYugPSDUuS7pWJWhcqLt0bOj6ptx
	D0CPCfAqU9umygIN0qGP1DdeRwwOGGKWPtBYHpjlNortSPoAdoWuy8AbYk2zLG8mbXcZ7jM4Hhe2n
	kBNI/i4UGnZz4WeZQxoJ/OQT36S1RSTcY0uSus+nUgIxxmub25g4LdFALah0Q48YTMk1pXJBS/lav
	giXJvUimQeOU/3w0bYtTJN4ZNfnrHsMgcerzh8BhGJ/kQ/yWSrTrAG/nIUkQmJhnSoKrj6gN654uw
	aLJbwtDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdknD-0000000D1hQ-0Gpi;
	Wed, 16 Dec 2026 08:55:23 +0000
Received: from mail-lj1-x233.google.com ([2a00:1450:4864:20::233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdknA-0000000D1fJ-0ajE
	for barebox@lists.infradead.org;
	Wed, 16 Dec 2026 08:55:21 +0000
Received: by mail-lj1-x233.google.com with SMTP id 38308e7fff4ca-3b4f6cc712fso15686911fa.0
        for <barebox@lists.infradead.org>; Wed, 16 Dec 2026 00:55:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797411318; x=1798016118; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BEX65x7BtB8QdYFK1oFOr3K8K2XJyyor15qB1eGhxkM=;
        b=V6Je0pqeZidgujjrfi4l1JWaoy4bosYn+Rxms+ImQ20GBwkU6e6MO5axs/+Uh5vkqs
         aG90+/FX7lHEHv7VR7EaWeFkIGEkNM8It8Nt9CRuyykPYEe2zc803bCJ2+0E5gwQxfmT
         6jlSXbJJ0Z+Lo4OLOF2kBz1wsSSHBN7keCmid4/OWKu+34SVXC+MLHppEM29kzCczDW2
         uGoeiM/zyWNfqPv1UvlGro1FF+Q3JDh2fm/Z+1YfRawJovftkbJwiqvwY8fdnH4PPo8X
         JUIfrwYPnbgis4tfrZtCaVnBPr8V5EeOif73TVU0DxU83i3wW1etbRARoQ+bTUkM1o/z
         fR9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797411318; x=1798016118;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BEX65x7BtB8QdYFK1oFOr3K8K2XJyyor15qB1eGhxkM=;
        b=T5WO0NDG8AfvMdb+FBBie/s+OMSfNfjKd42JeOLk2nYNhh5AtCa/Gi1Rcjs3FZUR08
         E+FUFEPYeOBk7wXeATav2VuNdMgqmlpy0KNgfOToGO1rtElxdSZRSlUVYWpCgPbmnIPs
         PHQVb+cVj4qy8Mhtq/FZtvCSg7ia27t9ubIAg9FRdHqOKCrT80/M1UxPwZ9rlsNfjkJI
         +Wp4g62LDyGpq2NnFXRCpyCIjcn9IbAj9mtYAK9Jb1tkK+zlI4pPksr8TbP2TKuqru4F
         4eVb19ojQ0b1j+I8WpR+IoW9hOEJBxFFY2hxaG7avU/pdkaXgwVrwDv3kOSdY4xR3X47
         A1XQ==
X-Gm-Message-State: AB4q+uFJ1czhUkdA8yQqU39fgJAbSKtCNhxNOhIMipC4ryH9RWtFZGpM
	aprzCdtReuI9ZHTfCALuVbo5Gc4nl6TkSMH6GRxByIoJU27R2NHxCz5VcLtnJlnB
X-Gm-Gg: AZFdTZf+Dl775wx4ws30L9J5ThFbR5sA1IKsg4WBP8xrXLGksfX/vvlsmpevHLxTX0L
	l4mvBtFVXnYcF9z7DiU2xkOt0683KrNF4UMq4nGQ5uIkKtwBFFVs3p0uMgHox4L5iYA+ChNJFID
	TjpkyJQOXDzbFes3kOKuVjTfxSiQ43pzl+vMNZuBsSKjlayDTiY5KBYawlGl5D5N94NOUe1ow9L
	ISvevP+URiisyEF7jiMT+oRMH9qJTZXw/LBj+bA3JkTf6xiCI8qREt9g69gmYHPQJEsANfzD1u2
	4hzEwdmyA6xV4aWlyx60Prg2E+/skgZL+mCHCFz/U9wNRCwVVREdUei+7zF+XSQHntpdTi6b6cw
	bFlQBlK3l59urcW76iOIUs2F18rSaJlGon8pWr5O0B9wRPRPCcFUGVaKZ3wWwvfHmRJLSRzdZSF
	ei/K3H5FOtw3Sn7HWYRyGc9ebwRUOPS9TKiEVDnPMVkOMw7PrPEKKXjFw7KjISWfwR28ZEmVd1a
	2q2auSIryeyE+evEK6O7lbVHmMzdCM8gqbuWCY8xUvrIsWhi+i7lZWf7GnhDaNZFQM3gum0lQMp
	UelPrpFsZ31/5uUwFAhhe3FG085AdtYc1OiIZ6qQhykqbrabduw/RFAio9NuP66Yc6HRenbnKqh
	b39Np9GRR++KNQvg=
X-Received: by 2002:a05:6512:3e20:b0:5c5:6b4:e53f with SMTP id 2adb3069b0e04-5c54dd2c654mr438676e87.41.1797411317913;
        Wed, 16 Dec 2026 00:55:17 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de8990b9sm4980371fa.22.2026.12.16.00.55.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:55:17 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH] openrisc: size the barebox region from the end of RAM
Date: Wed, 16 Dec 2026 11:55:13 +0300
Message-ID: <20261216085513.3794096-1-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_005520_284417_685448ED 
X-CRM114-Status: GOOD (  11.64  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The RAM region in the linker script was described as BAREBOX_RESERVED_SIZE
    long, which is nominally 1M, but TEXT_BASE sits at 0x1f80000 while the SOPC
    memory ends at 0x02000000. Only 512K of that 1M w [...] 
 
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
                             [2a00:1450:4864:20:0:0:0:233 listed in]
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
X-Rspamd-Queue-Id: 8A39A20210F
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::233:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Stat-Signature: j8wip6j5uspftcu4k8ryhdwiceggduqd

The RAM region in the linker script was described as BAREBOX_RESERVED_SIZE
long, which is nominally 1M, but TEXT_BASE sits at 0x1f80000 while the
SOPC memory ends at 0x02000000.  Only 512K of that 1M window actually
exists in memory, so an image larger than 512K was linked successfully and
then either overwrote whatever lives past the end of RAM or simply could
not be loaded at all.

This was not a problem when TEXT_BASE was still derived from the reserved
size:

  #define OPENRISC_SOPC_TEXT_BASE  (OPENRISC_SOPC_MEMORY_BASE + \
                                    OPENRISC_SOPC_MEMORY_SIZE - \
                                    BAREBOX_RESERVED_SIZE)

but 7ade2dcdd2 ("openrisc: drop <config.h> usage") froze the value into
CONFIG_ARCH_TEXT_BASE, and cf33f360e6 ("openrisc: bump reserved size to
1M") then doubled the reserve without moving TEXT_BASE.

Derive the region length from the end of RAM instead, so the link fails
loudly when the image does not fit, and drop the now unused
BAREBOX_RESERVED_SIZE.

Once the length is honest, the link fails for anything bigger than 512K:

  ld: region `ram' overflowed by 183480 bytes

generic_defconfig alone already takes 502K of those 512K, so the reserve
has to become real.  Move TEXT_BASE down by the other half of the 1M
reserve that cf33f360e6 ("openrisc: bump reserved size to 1M") promised,
so 0x1f00000..0x02000000 is genuinely available.

Fixes: cf33f360e60f ("openrisc: bump reserved size to 1M")
Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/openrisc/Kconfig              | 2 +-
 arch/openrisc/cpu/barebox.lds.S    | 2 +-
 arch/openrisc/include/asm/config.h | 2 --
 3 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/arch/openrisc/Kconfig b/arch/openrisc/Kconfig
index c81be0aa80..0ad18341ed 100644
--- a/arch/openrisc/Kconfig
+++ b/arch/openrisc/Kconfig
@@ -19,3 +19,3 @@ config ARCH_TEXT_BASE
 	hex
-	default 0x1f80000
+	default 0x1f00000
 
diff --git a/arch/openrisc/cpu/barebox.lds.S b/arch/openrisc/cpu/barebox.lds.S
index 726a9ca080..6d9ef8878d 100644
--- a/arch/openrisc/cpu/barebox.lds.S
+++ b/arch/openrisc/cpu/barebox.lds.S
@@ -24,7 +24,7 @@ MEMORY
 {
 	vectors	: ORIGIN = 0, LENGTH = 0x2000
 	ram	: ORIGIN = TEXT_BASE,
-		  LENGTH = BAREBOX_RESERVED_SIZE
+		  LENGTH = OPENRISC_SOPC_MEMORY_SIZE - TEXT_BASE
 }
 
 SECTIONS
diff --git a/arch/openrisc/include/asm/config.h b/arch/openrisc/include/asm/config.h
index d50d696e24..42c7b78435 100644
--- a/arch/openrisc/include/asm/config.h
+++ b/arch/openrisc/include/asm/config.h
@@ -11,6 +11,4 @@
 #define OPENRISC_SOPC_MEMORY_BASE	0x00000000
 #define OPENRISC_SOPC_MEMORY_SIZE	0x02000000
 
-#define BAREBOX_RESERVED_SIZE		SZ_1M
-
 #endif
-- 
2.56.1



