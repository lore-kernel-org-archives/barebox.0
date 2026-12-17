Delivery-date: Thu, 17 Dec 2026 16:43:10 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeDdO-002wbo-0W
	for lore@lore.pengutronix.de;
	Thu, 17 Dec 2026 16:43:10 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 8B4B6202965
	for <lore@pengutronix.de>; Thu, 17 Dec 2026 16:43:05 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="n/o0n/YK";
	dkim=pass header.d=gmail.com header.s=20260707 header.b=blk0nKpT;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797522185; a=rsa-sha256;
	cv=none;
	b=L2+fVJ39mL395VD5qVy/E2PRvB7HFCw6PNEUmqRT+KdeyWadMz2MhF/tATDcHh6xs3tACA
	MKA2XlA+SNVbuK6R04pTESbsV7ZkD/y8vumrXWZzHlLck7bNiPuxrLipjUhOHEHAbPXer2
	X2JvwK1JeUhY55q42RtWDqreF51W5QtB82E9RYO7PMZ157i663/H/unex+pPVKt5nXqEqT
	3t5Bf3Qp5Rju3IRbgbVO3cIyYpcNeend3s8G2yjWD/xftQxEqllKMnH3dlbRF9L+BHTZaE
	vnjWEGDOIuvvhjdMTr/pWATVBxLq13mQPN7uuCsFBEIRl7fSITqijw+JLQ0sCA==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="n/o0n/YK";
	dkim=pass header.d=gmail.com header.s=20260707 header.b=blk0nKpT;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797522185;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=iu1aTHuVjf65lbfqjmbG3MaBG7raIsLJkLEd80fHcsU=;
	b=HEjO/kVEUeFFyVlw8shz0ZI25EWc//qFYZAPIcQzslQvpeBtB3upsAEhP8jwiWlFy2kF2K
	aiUe2IqyJ+SDT1sbfzOLt3kNh6KL6hBWf55+KxQgYjPmqahO7eyNYZk7OKeqXOA0p09QQJ
	Te1V8EAYWRmOvcdI+3xiY5V3IeZ/mKmL3MjFs1798IxlY3asV4dcGsKNtLPDvhLR9mPqhK
	fkltl7fIRpBS0lD4yvO7HnO+LLtZ50Ncz1Cv1lEZWj+xPNQENhGNiQuR+lIjRqnm6f3RoC
	KMDOTto1ROlzfn/dq8d/f9PfN3HHub5xJDDLInuCbXr7OkM7RDHoU/04U9yQXA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iu1aTHuVjf65lbfqjmbG3MaBG7raIsLJkLEd80fHcsU=; b=n/o0n/YKbsnKsJ
	pjIFqtJpTtPyD/9bu0innqi8gvDS+sX1KEdfJkVyGeMQ/H05XsXMOhlr7f5COHQ7p10SdU2udqZaG
	dzpHMHde8QmrGszoXQqONbBqY8M/IrBuAcPkyttrbJAl1zuS5AYu/jY+X/pHAKG+VTMvAfmHf/sJi
	QHl00toDGRQVNfuzYU1rLwG21399T9sL6p75XS9N55XAz26VOrjqNSlRj4hrzOwrcTj9p8TH9QRBm
	xXKV9s6QUz3VvxrZzD0e5GLrrw6IrU+SNV0AnS52Xr/hT4vMNCWS6mYLolkb1MF4ii/YBLpCtKHcA
	pZWGsbVJ5txJxIeRiNNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDcK-0000000HECN-1nbL;
	Thu, 17 Dec 2026 15:42:04 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDcF-0000000HEAW-0N3h
	for barebox@lists.infradead.org;
	Thu, 17 Dec 2026 15:42:00 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4ec2361c706so528215f8f.3
        for <barebox@lists.infradead.org>; Thu, 17 Dec 2026 07:41:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797522117; x=1798126917; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iu1aTHuVjf65lbfqjmbG3MaBG7raIsLJkLEd80fHcsU=;
        b=blk0nKpT9mRrVlmGv3Jk18DuUR6IC7l+rldM4d+IHNPHlNo6+JnCGCcNGOwCme2gQf
         KisiZFhbhOeYQuC2dN6wv+glIakoT3XmPUntJOKEUVIbSyQ3rsyjvtIkLRQ5iIPSbla3
         CizAok9+fPDcFOSgfrKd4mNpVLiR7+ABg+cwZwVGmqEvPVHQrXmi9d4dFZe78+ptHAcZ
         m8vU3xVWbJ43E6s4zKjEjQnAL/ouzEOFeIlXFqdRxLv6c08aGq9RlDppq0s3DZ3XF2jx
         GfFJt/ONymYU6dA43jGIkL9zy3wjLVoDNelJmqax5wM/VMyzRGmMUTthu0ktQzk6zHr5
         p8Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522117; x=1798126917;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iu1aTHuVjf65lbfqjmbG3MaBG7raIsLJkLEd80fHcsU=;
        b=M4G3cfGBN2bDN+JXom4RS4n0YebimdDY7l+7Hag3xzmNh3Z0i//qJ9qlot8zDQ22bh
         LODhY/+sNopdyD8LlcEM1fNuSoy2BmMEYeuveVapjFE6XiHuezvOv1uHgyPzQfEoBl9Y
         frtgKFk5EkQb5sd8jbrehm0hvg+ehqE+lzWYQFyl+MfW9brdLVf921/vGUnBEj73weoN
         DbNgR7yD1fZ+E843eB2GODiGkWOsWmeNddL9YwY+5Mf0liYV5bBs6FqU1eOYbtGBWdcJ
         pEDO904ALIAqbRwE75KvrPmujl5uu8ymLAQL8MKZc2jrycZnkN9KvHusCb+pAbFg0vMH
         dR7g==
X-Gm-Message-State: AB4q+uEPNm+cMApN1+Hf/+m2mAwkV/zGkW4jzfSAhZgRHAZidQVkB0RC
	mvpKhybIj8FvPnsab0Nv9MroZqzTPX92N4dtIExGu/VSsyPP633AW3kWG651m8a5W/s=
X-Gm-Gg: AZFdTZdQNzPXe1MVao206t6kXziQh2doJb6Kd5Es8lWZJx7CSmJv3uOXi/WGCLwobtY
	OEtv8CFNXgdFy9hZqxlq9cl18aL5m/52RdoJ7YWcX62h7a+wdJXITXfNynUiLQ+8LS07UJf9X6S
	IPWXkuEA83XCSX86eF9rokgtK7pLmISt0cLnbiXGCzlYSr5N2E9X/oolsMfsnLRGYYkFopPNiPN
	+24/AlxnwlK4kiRbJv0iblPTGA646qqaWYLwQXuaV+1NjE3MDJQYI2+909uem3bgeM2nc6Kiook
	0no/eng4dmra5R5384M9ffrjq/Ex7OYnxrdZnxVm/pPQSJIFIu+n+JLfSfVSgpqcEOdzZb+ixxH
	sYXmV+QHmlUwuf/xT8+YFEngAkGtEXApmA6O9jW0tlXGbjXdpnWiRfabAtf9MIRMSSQM5J6IHRn
	LULkSeL3JFzuux7t36VX7HMwrEAS4V9KB14fQurRRMs8dpTDnLD5lE8XR6Kqv+p4frBqrZFd1Nr
	CJ1n8FBW8tEqv5fYPXPwv5xuV/qs15HnT83Z23KDUUxzw+VzxEOH6k9l2ZlsbQKd8X95cOcV5Ei
	agqQyLSkJfzxcy4k+g3+8/Hjn4443aBNSS4Bp5Z+rFscfOo9aXsF4aJY45uVn8niS5Xj/8mc45f
	1KBKm+z1Em6arBlM=
X-Received: by 2002:a05:600c:a00f:b0:4bd:84dc:6b3c with SMTP id 5b1f17b1804b1-4bd9e124eb2mr46428565e9.27.1797522116952;
        Thu, 17 Dec 2026 07:41:56 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd92e49c51sm140171925e9.6.2026.12.17.07.41.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:41:56 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 2/9] powerpc: probe the compiler flags with cc-option and as-option
Date: Thu, 17 Dec 2026 18:41:38 +0300
Message-ID: <20261217154145.3859463-3-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217154145.3859463-1-eagle.alexander923@gmail.com>
References: <20261217154145.3859463-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_074159_167792_50C9B3EE 
X-CRM114-Status: GOOD (  10.85  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  arch/powerpc/Makefile passes a set of obsolete or GCC specific
    flags unconditionally, so a clang build fails before the first object is
   produced: clang: error: unknown argument '-ffixed-r14'; did you mean '-ffixed-r19'?
    clang: error: unknown argument: '-mrelocatable' clang: error: unknown argument:
    '-mno-string' clang: error: no such file or d [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:429 listed in]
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
X-Rspamd-Queue-Id: 8B4B6202965
X-Spamd-Result: default: False [-11.40 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-2.99)[99.97%];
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::429:received];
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
X-Stat-Signature: xjcfdaxiobeqx3kmnghxmusxkzoih6pw

arch/powerpc/Makefile passes a set of obsolete or GCC specific flags
unconditionally, so a clang build fails before the first object is
produced:

  clang: error: unknown argument '-ffixed-r14'; did you mean '-ffixed-r19'?
  clang: error: unknown argument: '-mrelocatable'
  clang: error: unknown argument: '-mno-string'
  clang: error: no such file or directory: '__PPC__'
  clang: error: unsupported argument '-me500x2' to option '-Wa,'

clang reserves fixed registers itself and does not implement -ffixed-rN
for powerpc at all, has no -mrelocatable and no -mno-string, and treats
-meabi as a two argument option, which makes it consume the following
-c. The split "-D __PPC__" then leaves a bare __PPC__ behind, which the
driver takes for an input file.

Keep the flags but only pass them when the toolchain accepts them, as
the rest of the file already does for -mno-spe/-mspe=no, and spell the
define as -D__PPC__. The assembler option goes through as-option so that
the integrated assembler of clang is probed instead of the driver.

Verified with the gcc and the clang powerpc builds of
qemu-ppce500_defconfig; the gcc build produces the same binaries as
before.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/powerpc/Makefile | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/arch/powerpc/Makefile b/arch/powerpc/Makefile
index d54876c79d..fb0639960a 100644
--- a/arch/powerpc/Makefile
+++ b/arch/powerpc/Makefile
@@ -2,19 +2,20 @@
 
 KBUILD_DEFCONFIG := p2020rdb_defconfig
 
-KBUILD_CPPFLAGS += -ffixed-r14 -m32 	\
-	-meabi -D __PPC__ \
+KBUILD_CPPFLAGS += -m32 $(call cc-option,-ffixed-r14) \
+	$(call cc-option,-meabi) -D__PPC__ \
 	-fno-strict-aliasing
 
 KBUILD_CPPFLAGS += $(call cc-option,-mno-spe)
 KBUILD_CPPFLAGS += $(call cc-option,-mspe=no)
 
 ifdef CONFIG_RELOCATABLE
-KBUILD_CPPFLAGS += -fPIC -mrelocatable
+KBUILD_CPPFLAGS += -fPIC $(call cc-option,-mrelocatable)
 endif
 
 ifdef CONFIG_MPC85xx
-KBUILD_CPPFLAGS += -Wa,-me500x2 -msoft-float -mno-string
+KBUILD_CPPFLAGS += $(call as-option,-Wa$(comma)-me500x2) -msoft-float \
+	$(call cc-option,-mno-string)
 endif
 
 board-$(CONFIG_MACH_PHYCORE_MPC5200B_TINY)	:= pcm030
-- 
2.56.1



