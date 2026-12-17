Delivery-date: Thu, 17 Dec 2026 17:20:28 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeEDU-002xKx-2n
	for lore@lore.pengutronix.de;
	Thu, 17 Dec 2026 17:20:28 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 44CB4202139
	for <lore@pengutronix.de>; Thu, 17 Dec 2026 17:20:24 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=kO6ecmrJ;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=nUlowR+i;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797524424; a=rsa-sha256;
	cv=none;
	b=KrfcaTNdoxVnCrlaCu56cWMxXtA4StJUepmQliRsqH+DmdbnhZhEWOQ+Nn0rDEEdJZMyUN
	DAppvAe6EO3H9bQP301XOjuwqtLiWU6OYb7q492mtsJPXhgxvjqMjdQyS3qRQPyFzgFRPE
	dKmVRQyeexF8KzuM4z/IgCKUZx4ipcoMaBg4vyV9UBSKyvT6QtpSc97ENraaGUZ0xTaikK
	tbJvDW+QZ2JMB5thoFWp4Ke6ZxSmZu70VavMXBn1Adwl24zd2SaPepqfe11cW5mx6T3aXQ
	tHuw3AGtVThHEgIEAyibIq08LmgSVFDoBGoemljyRzMZNJWJW3V5tV6mujw6aQ==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=kO6ecmrJ;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=nUlowR+i;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797524424;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=lBXiZ/BudpWTcOrwYoLptu/24Ned+Bec5zwhZ2rnKE8=;
	b=H4hpahNNhiAkCR1QnDOO6KVI88p9URS/0KsuLCTJRsc00mOA2EXAaxOUf273BFOQCnEEuY
	0CjQ+LJzTuml2q/InlU9LsrnfPbsD8J/6mYvxjpRlUAoBIMv6ggomqDPuQcmpvK6q7UaVI
	PlWp34bP+IPMsk/qJE0WQ3Z4bG6O6akWqn343LqnJduuraZtreK/5GBJW/Cux50D86Bjgf
	6S7ZvcUEY2pfnbDM/iEpJqkB5EzMuwfXrJY9R4A3WAFp9Wos3nZavWht14yXAfncF0jKuO
	lTg5BscLi3wvz0uAQ0sYy1LP0QPmlj0BZckXBgpK8bxb63KYtTTh/CXMC0IVRQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lBXiZ/BudpWTcOrwYoLptu/24Ned+Bec5zwhZ2rnKE8=; b=kO6ecmrJMs5SZh
	hPSPZknNzoi+UpQLn+/u5n95Om6fsgjLx28TDfbqKk/gLIpm3cXlDyiDurxfMmev5wGa9olGctokb
	SV7mOoiSaGoe/4rAGeaNErEY57/CSYTLIQz0P4AAcAAmQ3+G1OU3xG9Jjy+ty/hlhQmQUVeYDw5qC
	ku6FGXJjtDxR67fbVAbigrMqu0l6oLN5fHKUPnMz2TeyTScIodfQpGismED/i+jVnm/7aoCNkTFeE
	DB0mNYHx6hbGEW/3VGN9ifoc6g40BhNT3pqpokmYIe8eTCLV22v81xPgfVF/xGloU44/PN5RYRbfX
	dfMbtSlF3JpgMxag47Ww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDcS-0000000HEM2-36L6;
	Thu, 17 Dec 2026 15:42:12 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDcQ-0000000HEI7-0MJ5
	for barebox@lists.infradead.org;
	Thu, 17 Dec 2026 15:42:11 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so9529095e9.1
        for <barebox@lists.infradead.org>; Thu, 17 Dec 2026 07:42:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797522128; x=1798126928; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lBXiZ/BudpWTcOrwYoLptu/24Ned+Bec5zwhZ2rnKE8=;
        b=nUlowR+iVnayuXbFvoK0LxY71SSxFnswgTHDNYCoQhGO3iq8DHDI8PEoqfGPbM7OzO
         M4HaraH7reHg+49GX9/5+SErm3koqYkRDeLs5WYk7qQYCS9JxP/pwYCiYJXX8Lkx+S/0
         5wI90yrqQGZUD6Cjs/z8kzIb566nq2+Mjb+ONvjwaWRx7F/tljzeG1yRaCLClra9QFZq
         N1Y8TTSgv0y/RibLIayy1Hs0/uZ3ZS463JjsAWo3Nl4JrvJfpE/lSVESypHauTrs2FDE
         sPHB/FP5fBUs1o8SBepRrwI7fkibJOQc5srLaVy2EEmolFvms6TY2HemD8dTn4lQJYmj
         Kdtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522128; x=1798126928;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lBXiZ/BudpWTcOrwYoLptu/24Ned+Bec5zwhZ2rnKE8=;
        b=INoQjvOEFicRVntY/8PGgPx4chxWeKEP7jKJWM3OPu2ec+f/I4BsEuTLRM9VM+Ugna
         i7HFGlWRCy0BoMJ43jvyhxWIKGo1PYbZl+tW75LXg/4AsIYNM20g3tx3tZZQcdq1lPXK
         +6toLwIBFUXeJK+TP82D5P9CY18Rm1Mo1RywBQ5fHikgDgusSMEyJ8OMU5yAvi8Wb/h3
         0btoMxPn1H1TpNUr0+6C3Sg3+bypaKChOGQmIS2nc6+Esa5B198chXm/qR/FKNH7z4Ft
         abFAqKoP2RFp2FY2bzy3T/3AUimQU2qVh08x+JzK50TTl5k9DP9FUu75aMSmHHLBSCGv
         78Kg==
X-Gm-Message-State: AB4q+uEJHT2Ao3U9zvdRQQUwHCf8X7euFvvI+mr9r45+2ehEgq3MeK+z
	EZxwNPQKijWdS3vJk+qcIjtkK+X98l3iivLFptKHwl5pPDT51EZJSjSlIICwka7zhus=
X-Gm-Gg: AZFdTZeiBs4i98/K/gCBhFmx4gkEAvXnJ2oHVB3wdLpBahTTFoFDebA/B+qM3SZCY0p
	I+1Irgjo95WdkJkdiweI76TWKhSzYlBtSBn5YZi+h2HZrysabQHT8KBVHYlf793Vb+f5d1YjxI0
	8HAVlYxyrOFw8QCk2mm3879tE2yphcuRbLEGn1UL6rfZ8KPgf1Ui1wZrdnQvKsbuhvlOstACI0J
	RZkBF94Bay/RFuXhSuIxpnVTo7iBD9adPc7yLkjB+7TbBYNpPe5dl+dylSc6QK06IpzgmQuPOde
	SCkMDfBkT2CTQ6jyVRildFeR3WpkTvEvDnO5F9jh+nJtm0hW8+NZgzmZdGrmv0EfoFw1ub0+duK
	58CPNfCKbgBclNzkL3w/7QbapXZsoGFK6I/OM/5w/oYH0ZvIwlbkiyWvApnxSj0yqoNTdcwFD9V
	8wgHOTiR9NaTz6BPH2U/hrJsgvV3fplUBwMcEbGDI9DAU8eq8wXwopsb10v3RHBSBRXi5v9fOvW
	0tc5b4hQSMgmo4oaIU3U21hT7sDxmc8TEG7qG1FO4cf/v4ZiwAokKxuwq+N+JzbOzZS6fd4+zF0
	2P6J2o7RpysTH+cBx2IFtSGgFJfartwwQMV5FP4QfO3J6DJ+bmLnNUpGypCUhBGu00y//6a1bAb
	hMZ8eha01O7yHjuoW3q7wp6PgT1YwJFWyFNKH
X-Received: by 2002:a05:600c:3f07:b0:4bd:9166:4634 with SMTP id 5b1f17b1804b1-4bd9e0bf808mr40721115e9.18.1797522128370;
        Thu, 17 Dec 2026 07:42:08 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd92e49c51sm140171925e9.6.2026.12.17.07.42.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:42:07 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 9/9] powerpc: discard .eh_frame from every linker script
Date: Thu, 17 Dec 2026 18:41:45 +0300
Message-ID: <20261217154145.3859463-10-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217154145.3859463-1-eagle.alexander923@gmail.com>
References: <20261217154145.3859463-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_074210_148207_334DD796 
X-CRM114-Status: GOOD (  10.77  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  clang emits an exception frame section for every C object,
    while GCC leaves it out of the objects this configuration builds. The section
    is of no use for barebox, and because none of the two powerpc l [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:334 listed in]
                             [list.dnswl.org]
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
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
X-Rspamd-Queue-Id: 44CB4202139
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::334:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Stat-Signature: msmkiarak7qoeduxp1npbjkuz8p5wk19

clang emits an exception frame section for every C object, while GCC
leaves it out of the objects this configuration builds. The section is of
no use for barebox, and because none of the two powerpc linker scripts
mentions it, it becomes an orphan and ld.lld puts it wherever it sees
fit. Both placements break the image:

  - on pcm030 the orphan lands in front of .text, so the entry code no
    longer starts at TEXT_BASE:

      _start 0x3e0eec0 instead of 0x3e00100

  - on the mpc85xx boards it lands in front of .rodata, and on DA923RC
    the image no longer fits between TEXT_BASE and the boot page:

      ld.lld: error: section .rodata at 0xfffefa60 of size 0x14880
      exceeds available address space

Discard the section from the architecture header, so both scripts pick it
up and no future script has to remember it.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/powerpc/boards/pcm030/barebox.lds.S | 2 ++
 arch/powerpc/include/asm/barebox.lds.h   | 8 ++++++++
 arch/powerpc/mach-mpc85xx/barebox.lds.S  | 2 ++
 3 files changed, 12 insertions(+)

diff --git a/arch/powerpc/boards/pcm030/barebox.lds.S b/arch/powerpc/boards/pcm030/barebox.lds.S
index a0466419f0..5f8f02fe02 100644
--- a/arch/powerpc/boards/pcm030/barebox.lds.S
+++ b/arch/powerpc/boards/pcm030/barebox.lds.S
@@ -126,4 +126,6 @@ SECTIONS
   __bss_stop = .;
   _end = . ;
   PROVIDE (end = .);
+
+  BAREBOX_DISCARD_UNUSED
 }
diff --git a/arch/powerpc/include/asm/barebox.lds.h b/arch/powerpc/include/asm/barebox.lds.h
index af9757f338..6bc5522b2e 100644
--- a/arch/powerpc/include/asm/barebox.lds.h
+++ b/arch/powerpc/include/asm/barebox.lds.h
@@ -5,6 +5,14 @@
 
 #include <asm-generic/barebox.lds.h>
 
+/*
+ * clang emits an exception frame section for every C object. It serves no
+ * purpose at runtime and, being unmentioned in the linker scripts, becomes
+ * an orphan section that ld.lld places wherever it sees fit.
+ */
+#define BAREBOX_DISCARD_UNUSED				\
+	/DISCARD/ : { *(.eh_frame) *(.eh_frame.*) }
+
 /*
  * The entry objects are listed in extra-y, so they never become part of
  * built-in.a and never appear on the linker command line. GNU ld loads an
diff --git a/arch/powerpc/mach-mpc85xx/barebox.lds.S b/arch/powerpc/mach-mpc85xx/barebox.lds.S
index c0c3cb81f9..6679a35b1a 100644
--- a/arch/powerpc/mach-mpc85xx/barebox.lds.S
+++ b/arch/powerpc/mach-mpc85xx/barebox.lds.S
@@ -169,4 +169,6 @@ SECTIONS
   __bss_stop = .;
   _end = . ;
   PROVIDE (end = .);
+
+  BAREBOX_DISCARD_UNUSED
 }
-- 
2.56.1



