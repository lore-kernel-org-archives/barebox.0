Delivery-date: Fri, 18 Dec 2026 15:39:49 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeZ7d-003GeG-2d
	for lore@lore.pengutronix.de;
	Fri, 18 Dec 2026 15:39:49 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 427CB205CE7
	for <lore@pengutronix.de>; Fri, 18 Dec 2026 15:39:45 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=DNne0rv4;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Agvbj2ro;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797604785; a=rsa-sha256;
	cv=none;
	b=EawtkPrcYY2IXcpo/vEL6JNZnljdH0SSHl3xjAX+7J4aYMPaHHS62BaKUn7/tEPiXpSYm1
	3Vdy5YKtLqgf9Bv/OlYJItAvrdlmUTbupQ+fz5r9ZYLb+0RiHJM0yxrVW5GgO6EN3mnzvd
	xJvzUMLZ2XpErlNcW8ZTBtrDwJVZmqSKmfsUbExnMZ37p3IGP8snMd1KR9w/dQ63P/k10a
	wHAPcim2gnlubVtYFCIwCcIDbnuS3b3Lxdvv9OlIfHvztd+XJWffosBqyB17eoFoXt9h32
	fWbaJcdsacmR/w7Y1aAMq335AULuYv76RGOGKM4M34aAspuWuqryl7VO6j87nA==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=DNne0rv4;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Agvbj2ro;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797604785;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=L6jL8DrV9xB9p+7nULl7janfBg6DjPBvL7C+jHH5pCk=;
	b=bnpmZqstmcQmxilUbSVdyroVoBDzk9V2svHV6ZbwArLHM6bjr+ZGDthh5j8PZNTy/lIgvj
	Uftqvawh/uYPESSvuHfRFTV/ORwUETjzbcu9XPz/pm9kRGsUl0WTtojCajnJKgeheVgmr6
	snAkYXneytU6wOZfgGD17tMWVBAAzCSNxa1Kn5yMLJuoLYvAjSC/araPAvwEIgTks0bA77
	R8uLb3n+tu/NN8nbzjht6MYp8UlbNQVLDxdA5olCf9qVip3yvM275cnfwAXVJzVXDzLdxB
	FvirfxPW3ST/cfm9EW48d/IYWO/9deXFO/JYsc5UkIMQa2T9hervLplQ0IbeGQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=L6jL8DrV9xB9p+7nULl7janfBg6DjPBvL7C+jHH5pCk=; b=DNne0rv4Ud4rmS
	AJ8QCKlHjBrrtAUtFEx9UKysPJuGKmdGEzHl75FSGemUZBdwj2bXSFCagYzS9zEzXuFyaSp60XbY0
	0E5nr3PZUK64LrGzXBL80FPFOBJtU98vO9LmFBwnKQo1wI8ZFTzqdKseb4ZUpJagJmV4lA018Bc6a
	1raiI662QiFgE1y7AbeFTBCUcRsW0ipdgQGKuUnY6LP0pfAPKhr4hL9RBFeu4b6A+zhZKntEMP4RO
	Eikx72+e1M+Ob8y2Hrhl8yFl/H+B/UQchW4sOLFwy3kb95NrowLeoyec9BlQjSePOlDRuNSKipblk
	CrRUcsmuYHDiSQezC1zA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZ6S-00000002nAx-3Hjc;
	Fri, 18 Dec 2026 14:38:36 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZ6P-00000002n7j-33nb
	for barebox@lists.infradead.org;
	Fri, 18 Dec 2026 14:38:34 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4e8cea62795so380109f8f.0
        for <barebox@lists.infradead.org>; Fri, 18 Dec 2026 06:38:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797604712; x=1798209512; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L6jL8DrV9xB9p+7nULl7janfBg6DjPBvL7C+jHH5pCk=;
        b=Agvbj2roryOgOVT8o2BKBuQt02yduADEw2+CjMJnxyNIgnsEPmGMPW0b1bYEPdB4yv
         FOJIj9JQcolA1k1tbNwG15VccrAY5+/TJujthbBp7V1FVXNhN5SVjvriZJyd3Mpc/fcG
         GC3RqxXRTeeYC2zERUImHo5VjtY1M07bU8q3ROZvgrYB9zUQV2Fdmytb22DvA+rbJroW
         JfLLYfrtOCfLW5CQYLaX5JPSm5myBfT2zr7XcNBGDVETOVyzEmreQNjBfbnxH8vKRreJ
         5z5/VmSPU2/zJPs+dlKK7+b3/S5usKyF3XoPIocLujsJoSruCnPs92CDjw1UpsEkmqpv
         iROw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797604712; x=1798209512;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L6jL8DrV9xB9p+7nULl7janfBg6DjPBvL7C+jHH5pCk=;
        b=whjywhxAecUhjWVyQJnFZlmkggKQAjj1NpsF46gA4M5/sKlUbaCEgI8V7hRAFt/Bvn
         Pxg+H744hQup58F/qe/y0jfIW20FRe2k4I9iipbEbAsPVsrgXdxFvaDZY7WY5LcJ4nEu
         cw4ISbz2QkKVSjc4sYDQGHQqwnRqcOdTa9V3fPkH11JLxCQ2PnfoIEZj10Jv/W8lksei
         dOx2TqVOVGWmYJwCRs7LYa8uheigPlr3lVSgovuKSOq7L/atmOC6YH3QLa+fMy9U/r2e
         AkgV1zg8BUIlq3m6SQS8HYVjb7vhzop+odvOBoFTDC+Vsy2Gir+MZMFVCXZGPbsIl0rp
         emfw==
X-Gm-Message-State: AB4q+uE/YhjH9nfsy9q2zP2rrwwG1kZJQl4vlX6AgmV81qMcPNz34DyV
	mmAF3k/h1eH6EtzJurT+gn1Oz2PnQDg4LcJXnbFitNQVlZzEh2vQZDwWYAIS/57m
X-Gm-Gg: AZFdTZfNJjCRnvxqFG5njyZqHz+d95cJdZHPeS0LAYJPqHVl56C0bUNDYKgL4VPdwKt
	RiyDMmG/rB2BtLxcYXx2uEGs3Sub3NCD3MEfyqd3duIMbZdQhpRFaDvFW0Wxg2OlRPVqFIh46rj
	rd0F55kbTi/LZ0tbnRSWoK4OwRseDTrvLCp+7Yjw6pfoSK04AEJt3B1ynk0yuuNEv2fEKpBC9qF
	R3B8JlT/fJD69f1VtUqzcQrBCf82FcMyJYILLhK4CkB6UQcWUARDCSsq4aSJPufgyqeJegFmipI
	alUn3iWaiPK41sSq1dJZras22Pky+4UyrXZ2ajJlvm4VyAzqgRu5RKx6wkseEG7oq4D8N4Rqq+q
	G164GlB89nu7XOt3eJUijjdQ749QuU7q7ux8WKxYTDLcCJLki0mdsFCS0+kszUDHzAi0unc0iqK
	X/ZJbxxQfXicVQnLjEOUCLATihY41OZYEBbkjEbHDVMxdL2Qiv9GoEVLk6zb1djIkvnowmWJcrB
	an4KuTS2XORoW6Esd4EsAUKOED+ryHOg7DF2oD9S5eaqGAeJ9NeAxyNeGOmvWPnsfNOGhl6kOJz
	bODk3IVFg6An+wBGgUt/pzwlYvVSkKIzPU8yHvGfofqHPQwAhaI05ecJRVCMLFXrT9b+vDwUPys
	R6jd2rnA88EVtSgw=
X-Received: by 2002:a05:6000:1789:b0:48e:60a7:e0bd with SMTP id ffacd0b85a97d-4ee512aa80emr215518f8f.17.1797604711634;
        Fri, 18 Dec 2026 06:38:31 -0800 (PST)
Received: from gentoo ([185.119.3.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec9c60c76asm9629474f8f.6.2026.12.18.06.38.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:38:30 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 03/13] MIPS: select GENERIC_FIND_NEXT_BIT
Date: Fri, 18 Dec 2026 17:38:10 +0300
Message-ID: <20261218143820.2840195-4-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218143820.2840195-1-eagle.alexander923@gmail.com>
References: <20261218143820.2840195-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_063833_785594_421CD3CD 
X-CRM114-Status: UNSURE (   9.32  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 1.5 (+)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  lib/bitmap.c is always built, and lib/parameter.c (param_bitmask),
    drivers/nvmem/rmem.c and drivers/usb/core/usb.c call find_next_bit() and
   find_next_zero_bit(). The implementation lives in lib/find_n [...] 
 
 Content analysis details:   (1.5 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:434 listed in]
                             [list.dnswl.org]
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
X-Rspamd-Queue-Id: 427CB205CE7
X-Spamd-Result: default: False [-8.61 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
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
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	ARC_NA(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FREEMAIL_CC(0.00)[gmail.com];
	TAGGED_RCPT(0.00)[];
	R_SPF_ALLOW(0.00)[+mx:c];
	FORGED_SENDER_MAILLIST(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	DMARC_POLICY_ALLOW(0.00)[gmail.com,none];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::434:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: iohh8tn36e7hu7tpwzx9ixsd6mehxese

lib/bitmap.c is always built, and lib/parameter.c (param_bitmask),
drivers/nvmem/rmem.c and drivers/usb/core/usb.c call find_next_bit() and
find_next_zero_bit(). The implementation lives in lib/find_next_bit.c,
which is only compiled with CONFIG_GENERIC_FIND_NEXT_BIT.

Every other architecture selects that symbol; MIPS does not, so a MIPS
build that enables any of the above fails at link time:

  ld: drivers/usb/core/usb.o: in function `usb_new_device':
  usb.c:(.text.usb_new_device+0xec): undefined reference to
      `find_next_zero_bit'
  ld: drivers/nvmem/rmem.o: in function `rmem_write':
  rmem.c:(.text.rmem_write+0x2c): undefined reference to
      `find_next_bit'
  ld: lib/parameter.o: in function `param_bitmask_get':
  parameter.c:(.text.param_bitmask_get+0x30): undefined reference to
      `find_next_bit'

Reachable with ARCH=mips randconfig; the MIPS-specific selects are not
involved. Add the symbol next to the other generic library selections.

Fixes: 757377a9ab31 ("lib: Add bitmap functions from kernel")
Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/mips/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/mips/Kconfig b/arch/mips/Kconfig
index 005366be44..d45577d569 100644
--- a/arch/mips/Kconfig
+++ b/arch/mips/Kconfig
@@ -15,6 +15,7 @@ config MIPS
 	select ARCH_HAS_DATA_ABORT_MASK
 	select ARCH_HAS_SJLJ
 	select ELF
+	select GENERIC_FIND_NEXT_BIT
 	select HAVE_ARCH_BOOTM_OFTREE
 	select ARCH_HAS_MALLOC_SIZE
 	default y
-- 
2.56.1



