Delivery-date: Fri, 18 Dec 2026 14:27:31 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeXzf-003FZU-2Y
	for lore@lore.pengutronix.de;
	Fri, 18 Dec 2026 14:27:31 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 3DB0E205BD4
	for <lore@pengutronix.de>; Fri, 18 Dec 2026 14:27:31 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=Rf9VMzfh;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Bnymuq2M;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797600451; a=rsa-sha256;
	cv=none;
	b=K5aFaWVV0IdA7aRECiknl3RWK3qWcA74EPfzy0YjoH8J0VECmbCIxDRp5QT5Sq7Mf4wDdm
	aUmD7haHZSgGOoStP5NFMqT/J6KP2Vsj+YX2ZzRUszvP7lQN5Vwh273xjXi4q/nQx6IymM
	r6UyDBDqml6ruJdBMdCB/knHFru0H9WrF617XnjowRUXvpj4SxyAgkz5kSHqKrUrp0k4UT
	V14O/5eNTQmZf6iyqL9RRRR7TBGFJtRq24B79usiC+svjH2r/ZpMe4K4kRw0ze2KdKUijX
	kJPgoiSi2zzL2fGWk7c3BNOvlSLKWjQ1F8rp/G/mnlnaJEuYYGrLwSDlzDq9Gw==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=Rf9VMzfh;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Bnymuq2M;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797600451;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=n9MhDtXNsD66Fl59X6GtIapMcMc8+NwRtz7GbflVwKY=;
	b=K7xSmpZ2ztqJQ0q0UCw9w4DmIVoO6JiTsuwtiZlhCWEBkwVD3KQtnaMp8V1A68kkNZ1bpt
	lpEf+VW7T/Yjdz68WZvkD+lMnVX/erpc7DvhDljUV/4zIg2h0wrmoYRhzO+loQepEzNVGH
	TdtVKk3UfwmHHcCbxR76PPMyB0bsYfakOaVCXCEYJAijm7d8cnF3IhSUrCQ4+dowjg8xYF
	mOZaPL0/yq9hxX1j+GpJjo/I+Qu8qcSIhqfL3XGL199kWz3s0MUnLTrezKcVmeFB4M7UfR
	43aYmQjNXj3Heos1+tul6qM2UaxvYOddKJ3Quloj76eC5ENSBCTrd/SXoxtQMQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=n9MhDtXNsD66Fl59X6GtIapMcMc8+NwRtz7GbflVwKY=; b=Rf9VMzfhViPBmn
	aGCILxldr32U9OwyqWXZj9nohTYUsPXhP+xs5iy985j/7QoDzTIqzndvBmPXfT9c+vqQZ9JflVfua
	VbqDIYVFY2lRV3rjWLWZrGmGp92NBnMo0nDw9qy5a+KR/pswT8n9Z6a62qC5UUcIvEGMdFMd4JC8f
	Xt6KrLyVvaE8q3TU4bPCfB68PTwPbusSxJUw3UKoyWMXAtw4i8hYLJxvA3YiKzqxgvIucjfFr27T3
	Fup4O5b8JYCD7wlprbxDUj5m4PoiGY/YGhEon+NMC0Q7cH7wlb+vSUogy6W+S0RhScLaw3O4evAL6
	5/d1QjewYtv0HvxfoxHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXv2-00000002ZBt-3c3O;
	Fri, 18 Dec 2026 13:22:44 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXuz-00000002Z5i-2cYS
	for barebox@lists.infradead.org;
	Fri, 18 Dec 2026 13:22:42 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so1167011f8f.1
        for <barebox@lists.infradead.org>; Fri, 18 Dec 2026 05:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797600160; x=1798204960; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n9MhDtXNsD66Fl59X6GtIapMcMc8+NwRtz7GbflVwKY=;
        b=Bnymuq2MnJwj1mf+GETX7IIwEGmkL+atO/LTRttzIgROoEkp8gidHuZT820/UzyBWV
         KpsHnm72p7Wy+wq3uCJhqgsNUNVNp5dgtHAyzOgO5sEBq0YUNKCySSR/q0C0cB+ZSsq1
         FtutBHB/zwOJSFJFB700jLfgYIQBhualwX/JOXqKTGcJ1nh2yEGEXpgbjnh1WVUzAzIO
         B93agdUWlGsvbalOrtlOIojEVVhcjPoHnOmvsBrr+J2nQFnGtm6p02QDYPy9sbNsgJEe
         HVXZxFMxkgTfVDk51UFPCU/DLnTjHAdVZIK+OCqRc3Bmd02qOlWVrRzbyiwhuwRNp3Fj
         Gs2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600160; x=1798204960;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n9MhDtXNsD66Fl59X6GtIapMcMc8+NwRtz7GbflVwKY=;
        b=Lvb3k5HTbOh8iAm5FKZcJy6A9N/m42zC/KPRdQ+ZGheHq/gr83d4UHLOQ207+QUZ+2
         rnzcLA/dS6H5u5+tJU4MdjMsFmUgPI5DkgoXIgcFzL1ITsCOe9yhbLMNPkyewCshXy2h
         c8uleR6mbxFNDjml+FdTBOn5t9ajEglYqnFK2lgmsUOf5gEE0sfST9aNcBLbaozs4IPz
         IU3aVRufD2B4k/27Q83noMlqB9yhw8L9whqsFVFms5U5HwgStr9rvDcIqkxahlAUTVeo
         xY9M78bVMd3tZ2Q7Za9RBlF661UGN7pZVGyXXD7Vgql6u81YFUVqSCEiUzpttpiTUqBy
         L29g==
X-Gm-Message-State: AB4q+uGehoHmG0giIgCWjvgyzn8rPx7WC8UtbHVTGnRK0zAwULFdXT+1
	U8YPkj5u56xLBY8Fr0Mnixp//Wt7JeWaxoaZGqsFPy16kc4EMVkdzH1oe0TtdHje
X-Gm-Gg: AZFdTZcXRR+4v6To2IbPOCrEBVbTHjRCKqyaqKil/056x59Tt1e011pHqTrV1yecgP4
	63f1WjbU9IvwWKlpiZ6vsVmLULHdzu+PZEKjCuKeAR/fc2naGr58Oeikwe7QeL2gJLP4rCFzkhT
	Y5JV5ucm4fopLBPzxTIOeeS0kz1od1wPStSz/4IDbqdyKaVd7A+GMnGCFynQYpSMEx6h//EGgWW
	r7Wu5fnTf1cqTEM+sOXvN2/2hYiC//Y29J/RfubHkmwuIM4ds+ojWVGdDmR0ZEA2XnzSLBTg/cr
	VXAmPnBul9RmvjULU4bN8Zuv78cCcoNLa4rwL95W8ltJi4Uf2S4Rf1OMSjT7nmqH++wYvO8VETZ
	54fHSl7mTyW3ov2Xjzg6IMD6vPXS67NlTZnFoVc8urf1/ZoMT01Os4t35OdNP/5WSVZHFWd0Ro6
	wIVG9ZUuYY/9MFJZvEjBJppvMjcHQqhTfyHQSahkrXDn7INTNuU8gtjcrP3OhixGuvq26WsfYup
	HAFewHd1CmWKw4q8foEsg+geZoy5A4XblOMGEbeEvcEDUh5tRVgJv4izo5Miss2c1NLdIln+i9l
	prE3R0eAFCdO8fuPl5gSEeo7fKYwHAol9gtcVgO3TXpR+dCP1HnIpNi99xqONixbKEX8AF9qYBx
	PbmPEGSIcMZXgMtk=
X-Received: by 2002:a05:600c:3e10:b0:4bc:7c4:2348 with SMTP id 5b1f17b1804b1-4bd9e0fe1f5mr92307855e9.15.1797600158430;
        Fri, 18 Dec 2026 05:22:38 -0800 (PST)
Received: from gentoo ([185.119.3.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecc2063730sm7695938f8f.46.2026.12.18.05.22.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:22:37 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH v2 09/14] powerpc: fix the place of the QEMU ppce500 entry code
Date: Fri, 18 Dec 2026 16:22:15 +0300
Message-ID: <20261218132220.1828138-10-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218132220.1828138-1-eagle.alexander923@gmail.com>
References: <20261218132220.1828138-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_052241_739581_986AD8EC 
X-CRM114-Status: GOOD (  15.23  )
X-Spam-Score: 1.5 (+)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The entry code of the QEMU ppce500 board lives in the .text_entry
    section of start-qemu.o, but the linker script asks for that section twice:
    *(.text*) in .text catches it, and a separate .text_entry [...] 
 
 Content analysis details:   (1.5 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  3.3 RCVD_IN_SBL_CSS        RBL: Received via a relay in Spamhaus SBL-CSS
                             [185.119.3.191 listed in zen.spamhaus.org]
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:432 listed in]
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
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: 3DB0E205BD4
X-Spamd-Result: default: False [-8.61 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	RECEIVED_SPAMHAUS_XBL(1.00)[185.119.3.191:received];
	RECEIVED_SPAMHAUS_CSS(1.00)[185.119.3.191:received];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MAILLIST(-0.20)[mailman];
	MIME_GOOD(-0.10)[text/plain];
	BAD_REP_POLICIES(0.10)[];
	HAS_LIST_UNSUB(-0.01)[];
	RCPT_COUNT_TWO(0.00)[2];
	RECEIVED_SPAMHAUS_PBL(0.00)[185.119.3.191:received];
	RCVD_COUNT_THREE(0.00)[4];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_LAST(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::432:received];
	ARC_NA(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	TO_DN_SOME(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	TAGGED_RCPT(0.00)[];
	R_SPF_ALLOW(0.00)[+mx:c];
	FORGED_SENDER_MAILLIST(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	DMARC_POLICY_ALLOW(0.00)[gmail.com,none];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FORGED_RECIPIENTS_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: fd3h11fh6o9k8z7346qhfrd8r9is6j1s

The entry code of the QEMU ppce500 board lives in the .text_entry
section of start-qemu.o, but the linker script asks for that section
twice: *(.text*) in .text catches it, and a separate .text_entry output
section refers to the object file by name. GNU ld loads the object
because it is listed in the command line and resolves both references,
so the two sections overlap at TEXT_BASE. ld.lld does not load a file
just because the script names it, so the build fails with

  ld.lld: error: symbol not found: _start_qemu_e500
  ld.lld: error: undefined symbol: e500_write_tlb

and later places the entry code wherever *(.text*) puts it, i.e. behind
all the other code.

The board is entered at the beginning of the image, so collect the
entry code first in .text, as other architectures do, and build
start-qemu.o as a normal object instead of an extra one.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/powerpc/cpu-85xx/Makefile          | 2 +-
 arch/powerpc/mach-mpc85xx/barebox.lds.S | 6 +-----
 2 files changed, 2 insertions(+), 6 deletions(-)

diff --git a/arch/powerpc/cpu-85xx/Makefile b/arch/powerpc/cpu-85xx/Makefile
index a902ecb9c6..0ad384de47 100644
--- a/arch/powerpc/cpu-85xx/Makefile
+++ b/arch/powerpc/cpu-85xx/Makefile
@@ -4,7 +4,7 @@ obj-y			+= traps.o
 obj-y			+= tlb.o
 obj-y			+= cache.o
 obj-$(CONFIG_MMU)	+= mmu.o
-extra-$(CONFIG_QEMU_PPCE500) += start-qemu.o
+obj-$(CONFIG_QEMU_PPCE500) += start-qemu.o
 ifndef CONFIG_QEMU_PPCE500
 extra-y			+= start.o
 extra-y			+= resetvec.o
diff --git a/arch/powerpc/mach-mpc85xx/barebox.lds.S b/arch/powerpc/mach-mpc85xx/barebox.lds.S
index 989fec7f1d..2a39df000d 100644
--- a/arch/powerpc/mach-mpc85xx/barebox.lds.S
+++ b/arch/powerpc/mach-mpc85xx/barebox.lds.S
@@ -64,6 +64,7 @@ SECTIONS
   .plt           : { *(.plt)		}
   .text      :
   {
+    *(.text_entry*)
     *(.text*)
     *(.got1*)
 
@@ -146,11 +147,6 @@ SECTIONS
   /* This avoids wrapping around to offset 0 */
   . |= 0x10;
 #endif
-#else
-  /* QEMU entry point: simpler, no boot page or reset vector needed */
-  .text_entry : {
-    arch/powerpc/cpu-85xx/start-qemu.o (.text_entry)
-  } :text
 #endif
 
   __bss_start = .;
-- 
2.56.1



