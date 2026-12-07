Delivery-date: Mon, 07 Dec 2026 13:07:28 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaXVA-007I84-0k
	for lore@lore.pengutronix.de;
	Mon, 07 Dec 2026 13:07:28 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id AF2242001FC
	for <lore@pengutronix.de>; Mon, 07 Dec 2026 13:07:27 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=KPOpIocu;
	dkim=fail ("headers rsa verify failed") header.d=infradead.org header.s=desiato.20200630 header.b="nWE43GI/";
	dkim=pass header.d=gmail.com header.s=20260707 header.b="rViJd77/";
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 198.137.202.133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796645248;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=OF52gfLMChSTawaDhW8a9FThfbYbxjWCSvgUEX48xW4=;
	b=SEsek4ERxqB2B2mLPie+fVFuaSoe5gANLDEiLtynOwcOdXR7SEL7j55/HnfLGUyDx5wnBx
	mOgIdzLqWMfj6FZxFoVjtLxgE41UQquRNW8xk4icxkVgjfABmXcBfIX0lljxxFT6G5IuAJ
	oDx4YZd1YA+/VwVXi/Ay036q2EI7ZVzwhOf3CACmoIuzAAu970bjLOAVjgr+zzzF87ZQP1
	VWIpjPCwmUTGhDJSdGxC5aKVVjz1hKG3E3FziQZEC4Nh/UvPrsmsPNQkhQ7M7niBoyBaOp
	h6rhfsCuoi2pCVtrJAKWIJAvPGxVybGAIOHMN4Cra8lg4iuqqCoqbVJ17pwmwg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796645248; a=rsa-sha256;
	cv=none;
	b=Ggc2xc9V5UZbdwZjWE/7kA7CUfJYoHOuSefjq39ZkzrQiVzB88QeJz/fXSVvxfbgeBMAB4
	pD0zlO8iSKRR4SeLepxtbrByMh6dYNdsnwLI+uvN3LBP/zy0Lsk6VduDdwbD4wkLi17/Hm
	SeQKrqVXIhYSeCvN/y9djLmJFT9bvAnYbkCImI6ii2hd8HCJrgoIjoONq+UaVBb/OGkq4m
	0qXvYAnRYY1o9Agkgj48myyVu5KJsm9pQEV1TwmqBxni3QReTi7r0r7e8UkNcYaiUYB40e
	tMNtRbgjnt0tYvaJHTErRztfoiddFtR8i6VvoKUl3DLTri88N34Al/1kgeGzUQ==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=KPOpIocu;
	dkim=fail ("headers rsa verify failed") header.d=infradead.org header.s=desiato.20200630 header.b="nWE43GI/";
	dkim=pass header.d=gmail.com header.s=20260707 header.b="rViJd77/";
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 198.137.202.133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OF52gfLMChSTawaDhW8a9FThfbYbxjWCSvgUEX48xW4=; b=KPOpIocuYlP3oW
	90+lXXnr0yGlsiJLfIhBnNdT8DyKbHcBVKjtvcHeJGFNwxB82PMZvYIbnt5B3oH8/AlSNOxaSs7ej
	SpsmXkt4vJywnybNox5xmoRQJ4XHX+4Se4U24I61tgaYfFXRaCTdAA49oZ6trUm+kIl81pyUTkMQ4
	DxPzK5rFJnMjDTKOeKYUX7LOIHZeirfi/9RgIAUmtHtmbOjVZxm3nLypmGD/nL5k4KeLcsIHYPb5l
	tV4VmVWUcldcQcjOZCvKMiUpnXwcFy7V0SeRUgNi2k8jzlvF8IC6/gRpcGIOnruEc5V9Ur9Wl4yfZ
	LPdy2pZ50ZIPD9IwaXUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQW-00000005VK9-2Fjx;
	Mon, 07 Dec 2026 12:02:40 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQU-00000005VGE-3aNk
	for barebox@bombadil.infradead.org;
	Mon, 07 Dec 2026 12:02:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=OF52gfLMChSTawaDhW8a9FThfbYbxjWCSvgUEX48xW4=; b=nWE43GI/QneoQ2diblQ9WUJCYA
	n6LmxhMZnJ33I4KvZ0x3LzGktSTczLfuPvVL+jOkYARSe98GaXGTpfSOTCw0DjVr2gQsH/IeTPtTk
	iUwjRzesd9yJXwpAW4cds9id07pCEn7L0tbzYOr7UmxWBcHfI3Dn7dDoFiXyVyMmeXjHaJQoQGYGQ
	JxX9rvngtwXKzGle93J+3H82uHffoiKvqUDK6lRW0ExBLweUdRvL3/f6v/V7Jq+9et9ADWSBJBlRa
	4pRXCOw3pApJdxrj7j+A8feAucbgIBOd/f5tHeeqa/kEcwC6fUT3euXr4sx99rOutKSYB2Z4eWI7q
	MnFvQr0A==;
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQR-0000000GM62-3WEi
	for barebox@lists.infradead.org;
	Mon, 07 Dec 2026 12:02:37 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so2441689f8f.1
        for <barebox@lists.infradead.org>; Mon, 07 Dec 2026 04:02:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644950; x=1797249750; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OF52gfLMChSTawaDhW8a9FThfbYbxjWCSvgUEX48xW4=;
        b=rViJd77/4P1Oj06P8/M84QAi+abKHsl96oRXay5LzdJwxVzpTBLQmm52SAZdU3GOhi
         YPF60WypUeZggcnm6fx3Ff+qdvur0+LrnAte8s09cDVy6o9juwXVqQ8svqwkaVdeRu7c
         9AszBj4Gtd3BXccUogpX9UssRe37KVyj3tlX6wsdVPJp3bwsZzZqh8eUUO088dCi0LDA
         0GCZesIILa6N+a70B4qIG7+/KiCkD1S1eNL3p8EShGV6zggKJQbOnu5OQ4CDcSEqm3/k
         vBT3wHIGAUNxzqcEBtVrUYYsCe9+IpHG0JW9uAwTHuIMRcd92DtG4jCGB2dbSW6Rdh3v
         V91A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644950; x=1797249750;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OF52gfLMChSTawaDhW8a9FThfbYbxjWCSvgUEX48xW4=;
        b=1sES1196HEOcVbcMKTLzLOs/w9f4nxVHQgzRRLbdUwk9wZna3q+34hhiufXOFu3Ieo
         rMIE5aU5m87KEdjSFSVWMtxivoA7UDOua9kl1AV1PuF7ah7Qg6oeeB76rMU7/GnJfH8Z
         o/oQQIj9Z6kec2ILLMKiOFFuYdQ6Rsj8RthW/qPDpujjrYsPsEUBBPumV3Bhgppr7EYL
         tTwYhv3fUsDxm4x7wMjgbpWGIfd8Srrf5naplKmG7t2b8m+sgF6CAg25+71od0jgLeNl
         rHNuWz2jGbTI9vvnlIDMjL9I4w74lNnNrOwgMlM39A77m0FZj+Dk95JCMo/adNr1GP8I
         dQOA==
X-Gm-Message-State: AB4q+uFv1sy41Z2t/J0nMlQM2BMfbOoPDf721chznDkYSk4yj/lu0vmq
	fXCJzHFDEodJ7rWsuX9n9yZNggueSKFuaDPCenr4V4PCpw3PwXaiDeU0/r59TF07
X-Gm-Gg: AZFdTZe9RISSAg4crydWQJGc/ajj+bSK0hvGlTzazTtbvjrla6f+BstJP+NZQeJ6fT7
	uQqc7Ws5ka2cDbjGDXwGMd4Z9Sl2yur66yTewaxz7w5sIbjcRlW+tvbW5f/sxc0R4S1RU/E7yf8
	gbyUoBA01SQ16k9tFZMAk9KuD6T6eqBTQqDfpbmmDKEo9ZD0go8b9Bi0Rm1lkBO8zu2QiqMLHOl
	f18D7w06is08la2e/reY4jjMOTMsUTQi536BgIetbJGorTEHZ98zlz+Rrp3lIEcgZbVkzVkekBX
	Od0zgIUC2Fdc50ImLIlRBryEFfj43IR42npq0KAs+/j56eTVW9jX4tbYPRDfXB1xLoz1soXgYPw
	oJ7IFR+cmEOUYcHq+KjTkbbeiCQUOmsqa71LNSwXKRgHldLP74yGDjFSDbRbPrEPwBB/+4S2GMB
	uopdCw9zfOueZdf4YRyX3jwjGw8Qji3nBLOSjtk9YTF5YiuEdMD6Qx4+CWtPnsomc4WIbV5CqF+
	qZatNzFi04WrxnpYZFk4/kJzj2uGfT918eoXax0mQ1Xie+Y2npVM2LUil2zcElObhzCAHk2md/0
	E5oypwwKhEA9omytPrEL9RRNfj3MKROyEQ==
X-Received: by 2002:a05:6000:3c5:b0:4a4:368:409d with SMTP id ffacd0b85a97d-4d1e291c322mr20620889f8f.3.1796644950157;
        Mon, 07 Dec 2026 04:02:30 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dce37dc3aesm250637f8f.42.2026.12.07.04.02.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:02:29 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 16/30] ARM: pass the endianness flags to the linker via KBUILD_LDFLAGS
Date: Mon,  7 Dec 2026 15:01:51 +0300
Message-ID: <20261207120205.1383217-17-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
References: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_120236_035163_B3472A9C 
X-CRM114-Status: GOOD (  13.91  )
X-Spam-Score: 0.1 (/)
X-Spam-Report: Spam detection software, running on the system "desiato.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Arch code must not modify LD itself: the variable is part
   of the toolchain identity recorded in include/config/auto.conf.cmd, so a change
    to it invalidates the configuration on every make invocation. 
 
 Content analysis details:   (0.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:42a listed in]
                             [list.dnswl.org]
 -0.0 SPF_PASS               SPF: sender matches SPF record
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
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
X-Spamd-Result: default: False [-11.61 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	DMARC_POLICY_ALLOW_WITH_FAILURES(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[198.137.202.133:from,2001:8b0:10b:1:d65d:64ff:fe57:4e05:received];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	TO_DN_SOME(0.00)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FORGED_RECIPIENTS(0.00)[m:barebox@lists.infradead.org,m:eagle.alexander923@gmail.com,m:eaglealexander923@gmail.com,s:lore@pengutronix.de];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::42a:received];
	RCVD_TLS_LAST(0.00)[];
	DKIM_MIXED(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	RCPT_COUNT_TWO(0.00)[2];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FORWARDED(0.00)[barebox@bombadil.infradead.org];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FORGED_SENDER(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	R_DKIM_REJECT(0.00)[infradead.org:s=desiato.20200630];
	FREEMAIL_CC(0.00)[gmail.com];
	MID_RHS_MATCH_FROM(0.00)[];
	FORGED_RECIPIENTS_FORWARDING(0.00)[];
	TAGGED_RCPT(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
	RCVD_COUNT_FIVE(0.00)[5];
	FORGED_SENDER_MAILLIST(0.00)[];
	ASN(0.00)[asn:7247, ipnet:198.137.202.0/24, country:US];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	DMARC_POLICY_ALLOW(0.00)[gmail.com,none];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	FORGED_SENDER_FORWARDING(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,infradead.org:-,gmail.com:+]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: AF2242001FC
X-Rspamd-Server: mx1
X-Stat-Signature: pibizgc7nnqfseqg4958i3egatg6ghyu

Arch code must not modify LD itself: the variable is part of the
toolchain identity recorded in include/config/auto.conf.cmd, so a change
to it invalidates the configuration on every make invocation.

Concretely, CONFIG_CPU_BIG_ENDIAN makes arch/arm/Makefile append -EB to
LD, while the recorded value is "...-ld -EL". The mismatch makes
$(autoconfig): FORCE fire on every run, and the build then loops forever
in syncconfig without ever compiling anything:

  SYNC    include/config/auto.conf
  GEN     Makefile
  SYNC    include/config/auto.conf
  ...

Store the flags in KBUILD_LDFLAGS instead, which is what Linux does.

The PBL link command in images/Makefile does not use LDFLAGS_barebox, so
it needs KBUILD_LDFLAGS spelled out; otherwise the PBL would still be
linked with the default endianness. arch/mips/Makefile already reaches
KBUILD_LDFLAGS through LDFLAGS_barebox and needs no change.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/arm/Makefile | 4 ++--
 images/Makefile   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm/Makefile b/arch/arm/Makefile
index d433ae7270..2da9a2a4a4 100644
--- a/arch/arm/Makefile
+++ b/arch/arm/Makefile
@@ -36,10 +36,10 @@ endif
 
 ifeq ($(CONFIG_CPU_BIG_ENDIAN),y)
 KBUILD_CPPFLAGS	+= -mbig-endian
-LD		+= -EB
+KBUILD_LDFLAGS	+= -EB
 else
 KBUILD_CPPFLAGS	+= -mlittle-endian
-LD		+= -EL
+KBUILD_LDFLAGS	+= -EL
 endif
 
 ifeq ($(CONFIG_ARM_MODULE_PLTS),y)
diff --git a/images/Makefile b/images/Makefile
index cad2e81f15..876e69e478 100644
--- a/images/Makefile
+++ b/images/Makefile
@@ -63,7 +63,7 @@ BAREBOX_PIGGY_OBJS = $(obj)/../$(BAREBOX_PROPER)
 endif
 
 quiet_cmd_elf__ ?= LD      $@
-      cmd_elf__ ?= $(LD) $(LDFLAGS_$(patsubst .%,%,$(suffix $(@F)))) 	\
+      cmd_elf__ ?= $(LD) $(KBUILD_LDFLAGS) $(LDFLAGS_$(patsubst .%,%,$(suffix $(@F)))) 	\
 		-e $(2) -Map $@.map $(LDFLAGS_$(@F)) -o $@		\
 		--gc-sections --defsym=__pbl_board_entry=$(2)  		\
 		-T $(pbl-lds)						\
-- 
2.54.0



