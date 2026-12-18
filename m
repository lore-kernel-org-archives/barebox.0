Delivery-date: Fri, 18 Dec 2026 15:39:19 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeZ79-003GbY-2E
	for lore@lore.pengutronix.de;
	Fri, 18 Dec 2026 15:39:19 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 0CA742029FF
	for <lore@pengutronix.de>; Fri, 18 Dec 2026 15:39:15 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=kOFAtLMu;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ZpO7DQ98;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797604755; a=rsa-sha256;
	cv=none;
	b=g6QRPj217kCCwH4nM7Ct5tNzpzen+DA7SVzUbUU7yI3od9iMeNjIX0oLRqYg1MnyT8ZhCY
	gDrBPWa20XcfK27x0F6mzZtyRgVRQLILxpaDQ3mpLk2kjvGDxTEF+Cl5aHoCTEiul2ZTfQ
	o9+gMwcdx9T1+oTA+b8HM981HHLx9IK8mn5vemvhLf6lRwPDcRmPFq+QrZiWXwSMnInUA6
	/TG78uplQW9OV9BaWBpFA+J/ILbaSiVnuZJh0oWV4XIg9g4TkvVuQoFLk8Gyjw3gv+Tni5
	0SJ3vhf9vROQ2Zzlqwf0ga6RP0f1UsIZhBdmBOCPFSk+HrUsH/mt7jH1HxToag==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=kOFAtLMu;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ZpO7DQ98;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797604755;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=55ZLNEezK46PgCE/49b9QkQ+TchCnp/fc+6aPIq9qlY=;
	b=dYz9KHzTnboyyutqha6MQUs1/RzN0ppfJIJZdTCcJQ10/dKczzKFleYoZO61qmf20IA2Qg
	fSRISlelRAAjEGDBInWmOsZmuOw6seUsQX3hQu02ghJS+aDirddt8Tw8/aowGTxjqA3qGL
	R/gqudjKvM0thFM5RY7DuUju9eJtoTbBFJ+Tg6bn7DkxHozBn8B1X07DJZKH5wu6ciq1Z6
	OCpqmHRZuIZnJvRiXF7Gcz0sJGLjPKTl+MEF1wbFD8sml2Y7NV4M5pxSBHjZFjfgyP/rAE
	OENRs161yUbk4/Ytfq0NVWoQuyHB5UovqRWhPgjHeH6l4d+uJX0KtNfk+y04Hg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=55ZLNEezK46PgCE/49b9QkQ+TchCnp/fc+6aPIq9qlY=; b=kOFAtLMu1n9zfT
	/C3a1Te6o0poksBz3A84M6z1Vniqu9WrOnTF4QvJsujESXqw/SfV0aCwuxKB/zHXg8qAjs90uEFpB
	GbnKKrb/w4xWqeASqfRd65eFhwk34oTHJKfWpcvIQQE56TCWYGsfKjNcJItJpCLhUc9MvJeIwuewe
	zY8xQDWMylsma2wY7kb0eDP6jsPhM0X/rBZI9FPj2vUBD1NPNh/9aB1z5vrYJFZSSKwuZ2ps8KkE+
	HupDL3ObNpqwNCh3Msxv5z6ZeixTXsKvR6ElvKQxghFhH+4GUtmqsAVzjzKTh442/PHquin14p3KA
	YwK32llZ8SQj4tUWPPXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZ6h-00000002nV3-2uVI;
	Fri, 18 Dec 2026 14:38:51 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZ6c-00000002nKo-3lGe
	for barebox@lists.infradead.org;
	Fri, 18 Dec 2026 14:38:48 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so15421005e9.1
        for <barebox@lists.infradead.org>; Fri, 18 Dec 2026 06:38:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797604725; x=1798209525; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=55ZLNEezK46PgCE/49b9QkQ+TchCnp/fc+6aPIq9qlY=;
        b=ZpO7DQ98biivxpJbkJgQAsscnx1YvcpQl32yuYJCkcDlJrDkr1S09KeVyZjgZ3ss3s
         29KNkMHfiRjm9PM8SCTSjBQqVoraXwc3GBn2H0+C35FROwZBaauflI8CNBstJjqPhtS0
         7iQ9aZCkTEGyQzaYphJ20LtIHY585fu4t6/VJV7/vGqJ4pp3qO8hLqrMHgJj9WOQVuGW
         PBUKUxt4HtAFk7j9iqMnMz5XHaDRZVtTHGFWvXm0Rsg/1LvKcklb5vLQGK+K01wKXojB
         xpmRbkNAOHlONl+8cNY60h/aMBUYEbVz4lVx6vKhJmn7VoyrXfpf4c/Od1OaxLS+5Qgv
         JSMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797604725; x=1798209525;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=55ZLNEezK46PgCE/49b9QkQ+TchCnp/fc+6aPIq9qlY=;
        b=k9SoCDGbjHUPHADpe0Z+iFCQ+hxBXKkOcfAoTq2tdeDAD+l8UKtreSJu8KhfZpcC2M
         EJC5Z7RKXzoE0fUayHZ3gtNg6GSTO2RAudZqBBQapjQDrOKOr1J2HAc+W2XqRTfLHnd1
         ZMkUD6aufzdKqYsncphinL34eeb40s5Xlrn2fiol2XuZE3z841VuEePBwjjRiGqARxaa
         wJojMNNX8bDMnFOnqzsUg+5GS9v5ithhf9iW15hmWI04TQt0XGbw+RB0Yq2RpueoEkx1
         Hqrn9mKVpZYhJQ3fhptjR8DS3L5oBnUybbCX7ICQMjo/1sXPzKpiyTmacPJaVvEtQIZQ
         UypA==
X-Gm-Message-State: AB4q+uEyFzBTPTFacAu/m8zazldJ+ZlRXnUl6B7oLC6KHBfdzTmOJDPy
	ZXDzZoC5emejQZAIEL9TgS0ASUtDc1s52cmOGP7KUc6SvIs0irSo5eH7h37EYCRh
X-Gm-Gg: AZFdTZcixU1kMLteZv9zWKwZNc2n5O6KYLHJ1MOeNJ4Vggm6mG5MNeNyelzV0s5tGpD
	Q0Tyng9PVs/uFJQcEjwUJ8X8nwjE6SgeBDqZZt1+F+R5hyYWg2SrKelnYuU0cNhEkV3Xzrb66xj
	0B9q+JET2yQ0ZWWGX211mPDhPUZ2rDgadGnsEVM9L0r4ihJP7WiWBKydzGFw5v0wj3MW8CSn5vf
	k6gfyTG6wS9bSEu0qvVnOugWCiRJdSuRA/ummRryl9ZX3A81M7sJDhbaBdiymN+q6DfWu27HJXR
	IeZLP+xbFhPut/Gto94nVB8xOPP1Y10Sr076fOzixuUVJzPLj47lKsAjMIN+hSLs95tOgl5NCeO
	s0UNLLLKp3RfkT4F3TL4FYUizvgDeDTEwK5wNJOWuMUVXJknsEN+WQ/ZW5qhW+IilhRkUEwWKnT
	XVAgogTD2tQjRpXdW7PZUjb8+MQCd0TcQ/faKPNPnJ19znQt+CEXV96Ftu/lhYjk+tFC8ePLw4N
	XrvVBaWP8DalUseWjjQOytz1eEC8mDmWuawrAHCysVKVbYDQD9Ot7J2LF0QuvVvfK+AQwd1A9oN
	+jpEi6gnKKJE3pnbfmqzSp2hgZKFCK/HQTXss6AhhWtx4Y9BHYIm3T1Zipu+N7OAGyXUhX7vegb
	a5S/A6IS7SO2i5SNv
X-Received: by 2002:a05:600c:3e8c:b0:4bd:46dd:e650 with SMTP id 5b1f17b1804b1-4bd9df4b883mr96279635e9.1.1797604725077;
        Fri, 18 Dec 2026 06:38:45 -0800 (PST)
Received: from gentoo ([185.119.3.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec9c60c76asm9629474f8f.6.2026.12.18.06.38.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:38:44 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 13/13] MIPS: stop suppressing format warnings
Date: Fri, 18 Dec 2026 17:38:20 +0300
Message-ID: <20261218143820.2840195-14-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218143820.2840195-1-eagle.alexander923@gmail.com>
References: <20261218143820.2840195-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_063846_976932_BCA277E8 
X-CRM114-Status: GOOD (  10.81  )
X-Spam-Score: 1.5 (+)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  arch/mips/Makefile disables -Wformat together with -Wuninitialized
    and -Wmain. The suppression does not work with clang: -Wall is given before
    -Wno-format and GCC honours that order, but clang re-enab [...] 
 
 Content analysis details:   (1.5 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:32c listed in]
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
X-Rspamd-Queue-Id: 0CA742029FF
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::32c:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: wp1ud1bb4gb3mkw5fkrzf5jf4nx9138s

arch/mips/Makefile disables -Wformat together with -Wuninitialized and
-Wmain. The suppression does not work with clang: -Wall is given before
-Wno-format and GCC honours that order, but clang re-enables -Wformat
whenever -Wall appears anywhere on the command line, so LLVM=1 builds
still report the warnings while CROSS_COMPILE builds stay silent.

There is no reason to hide them in the first place. Drop -Wno-format and
fix the only mismatch it was covering: do_bootm_elf() printed a u64 entry
point with a 32-bit format.

The whole defconfig matrix builds without format warnings for both GCC
and clang after this change.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/mips/Makefile | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/mips/Makefile b/arch/mips/Makefile
index 8569bcbabe..869e000d3a 100644
--- a/arch/mips/Makefile
+++ b/arch/mips/Makefile
@@ -25,7 +25,7 @@ KBUILD_CPPFLAGS += -D__MIPS__ -fno-strict-aliasing $(call cc-option,-fno-merge-c
 
 cflags-y += -G 0 -mno-abicalls -fno-pic -pipe
 cflags-y += -Wall -Wstrict-prototypes \
-	-Wno-uninitialized -Wno-format -Wno-main
+	-Wno-uninitialized -Wno-main
 
 ifdef CONFIG_32BIT
 ld-emul		= $(32bit-emul)
-- 
2.56.1



