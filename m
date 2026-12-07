Delivery-date: Mon, 07 Dec 2026 13:07:11 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaXUs-007I5C-2w
	for lore@lore.pengutronix.de;
	Mon, 07 Dec 2026 13:07:11 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 687B62024B9
	for <lore@pengutronix.de>; Mon, 07 Dec 2026 13:07:10 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=IlXiyXTh;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=B2uVo0As;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 198.137.202.133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796645230;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=ZyYGL7LaEOeqso/8lIr+yhKslJTIgBxGtgQT1N39tuY=;
	b=e6ZZrp6iXCsyZ/ny+HCH4zA4TQ4LBABgYSv1cuq01C+PhiWkPLaI/mSJhej8aN1eG3lnEG
	RP1zHDr7fYy9M012ye7fvzAT8wQ+2fRvg0J4y+B3FOYXsjIYhBG7axj/ZnlVpyc58EMAMR
	bfGYaPM757lAt7tuXSbT0RQrJb7c+iNR+GzCyi9TAuGgLMCKkvs1Xj/BA6Q4EwBCwEe0jk
	mhcHgRSRa1hbSlJdc+zcOHVBjW9R6Pzegq4J/4SfC1uHPlAplYs/QgJ/xYJi8ouEZva2Jv
	uWwQPF0HMpcIGs+Wchs1VZIhz7KruBh1VsyiHQBw2soHBWQvnj0ScLKE92j5NA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796645230; a=rsa-sha256;
	cv=none;
	b=LBg0FmleiNdOG+fdtFkAwERdwD6PGM5ZGkgaFcMHiNPRnB5mJvxuAAy70uIyzP8Cgy5CXw
	IP8L9WG46dw5DSKFs0WzIa/xA908TaEsEr4Jm4k4basdoj97NJ2Td8NyxEV6B1IfWPjLo1
	rvavdng2yTyCUi7f9clA5De0EAfaxVyyzzf2O8Gxu2fZg0TsFQfn+tBXrCuwRCGCwpdBns
	kg3QpcQoRP4UXigwy9nVSPAWNXpDyy3whp6An/5ampst5/HTxX3fqpGWux7r2SUgdbb0hQ
	lT6zxy/NXkcA2enePBiaf65P8yaMhL4VTdxTN/CxBR9JZ3vnxAORjEF9Csf5Pg==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=IlXiyXTh;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=B2uVo0As;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 198.137.202.133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZyYGL7LaEOeqso/8lIr+yhKslJTIgBxGtgQT1N39tuY=; b=IlXiyXTh3Tzr6u
	sfwNZc10MZBGlSQkU+shOCnOLMQrdViXD2dy/FzCtl0ItPh55xD0eLdJxPtb+WoEDAVaDWQ8cQ1Gb
	KiWS6/ry+jfoE1AQGHKeUuZyLq/Ghaz+wZUHVNArRgHjg6j2wy6aRCXrqkEykF7UVSlaAR6ZF53R9
	sXlxPSBrdtZZYMGAD+V/xQ2Iy49GuW6iF6RBDg/WkNNtxP6AncdpC6FccuV00O6ggecWD6bX1TB/Q
	nkkZFSMnMnPGSStdhYZXwveU4MwkEH/zvS/rrZWR7WYhc6TxbsKKIRSLsfBZw+ahO+sk8sZ3dxpiP
	2ntf3MStZ6mcjZH3W+Rw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQN-00000005V7M-3W91;
	Mon, 07 Dec 2026 12:02:31 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQL-00000005UyW-039K
	for barebox@lists.infradead.org;
	Mon, 07 Dec 2026 12:02:30 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-492f0a1b685so2828187f8f.0
        for <barebox@lists.infradead.org>; Mon, 07 Dec 2026 04:02:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644947; x=1797249747; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZyYGL7LaEOeqso/8lIr+yhKslJTIgBxGtgQT1N39tuY=;
        b=B2uVo0Asp3V5V200vq9wjATSCJhZ8FvCRU2gesUCvps6DVuPpt7+jB6ajPdUlC/NI1
         Pt7BWT5fGTD/KeCYwqDFSWrlQa2A8Y0CapuwOziLDiYJvxhmKgbmW9gmnHo9EtcgtqX3
         LskvxwiUUONF0UNXXsFvS4/29G5lsGw8TGaINS8LB55KllLhti0zul0Ml1lU1qPXDTk9
         J0bl5jbXejlsoe5UzILe5DQKs1KM+EERG1hAL58JSMWPTzLhraEd8osTW0YWjZ2/Mt5l
         2mBlHInlzFoiDKhAqzNC4dxXNhQInvqWWhbFN5y8vg7fQX61Ih4DDr+FwojqTjK8OqQu
         gU+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644947; x=1797249747;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZyYGL7LaEOeqso/8lIr+yhKslJTIgBxGtgQT1N39tuY=;
        b=brzn5mYItx6YD6YetiABmifBSdyDZzJCA5hfRCT9omlT6AUV4gmsBdPknJb3V4YBD2
         ABQ8th/JJQrvs0OKLm4nWSoKjOz1eNEjLOk/II9xHSV0MyoDVwaYMt97qw2ROyiSIfSk
         w9aZfksmwjc9+1c+nv4R+JBmIxRvI12wkPdRn0o53ap4XPCrWSkjXgu79LZg9TQZjnhu
         eu6Ps2x/9tKmI4KNp5o6orRavc33oE99yBZ7kuDdfL7yFtRZtVa2+PdjLTtsrDGHZhXm
         6BzSeKgAjTKtdUi0MdJJQttJPdDs0b8K3aAhWDv3ACC2qyALO0ZBki6Di7NbvmD1GOzc
         fcwg==
X-Gm-Message-State: AB4q+uEMMQblwute1uOd4UNZvEq2wrTvJi3tQYP0U9QA5byhu1I2tIMP
	e1fGSq0Qzy4QYBtmDpuxgiHyVxfAOeSjBWwEm8+yTGfqx4R3H/FW4dPTGi0M0Sdn
X-Gm-Gg: AZFdTZd0h2chHHwKLX5416fUxn3WudCdNj6YVk87qzYYzSvSTu5kSYahxCTCMt/A647
	n11WPOroa0Ix+WBHbDx+ATsiunG3chBPtPpPvlo1Dp//E3Dtz1NO/sHUnyl+aWzGt7RYfyq3618
	C072BghjePAU+tPtOapIQkbegZb+B/NbLif+HKt0FXP9ExcKjC87YDnfu1uXDlYYvufrOl2FAIj
	gvHEb0Uu2dZcSmU84uCYCDUrrFFcY8vBDYLW3ySw4aJZRVQF4C/AD7B4PIxoWK0J3y/CMrYeDe4
	bDfRn/ulA+QSh5/hOVstIkzAuzoSIETkw44Lxle2YDJR+ZByGM0U0dmYBLCC2n5xCFGxCmlN24V
	t+EmxiBqpXx4kacClIwcf1lw3KE1GOLWdKkphU1u0T75A/iTzfkG08Jw3aBNcR+deFzQnoBiCkA
	NNvvGyP+SXbbUdeMyGwObV/VECtvHrELpPHf8B5m5DVdNU/+sIBd13yo/qJJclbFZJ81ghwS5mk
	HnmimjMNCcbW5q0L935Mf5Wf3nmyfiKqcfS4HX/49l1YBRtE9BQ7QhVn9Hd+r2+VZN2DDMdMUyj
	M2o/GfTSvSSjwZMOTFWmz6+cGyYbpaUbHw==
X-Received: by 2002:a05:6000:1866:b0:4a7:c7bb:5291 with SMTP id ffacd0b85a97d-4d1e89e5bc9mr19470582f8f.19.1796644946674;
        Mon, 07 Dec 2026 04:02:26 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dce37dc3aesm250637f8f.42.2026.12.07.04.02.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:02:25 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 13/30] kconfig: fix discarded const qualifiers in confdata.c
Date: Mon,  7 Dec 2026 15:01:48 +0300
Message-ID: <20261207120205.1383217-14-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
References: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_040229_120881_44204050 
X-CRM114-Status: GOOD (  12.00  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  glibc 2.43 provides a C23 type-generic strchr() overload when
    _GNU_SOURCE is defined, which barebox preincludes for all host programs via
    scripts/include/defines.h. With the const-qualified input, the [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:433 listed in]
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
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	RCVD_IN_DNSWL_MED(-0.20)[198.137.202.133:from];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	RCVD_COUNT_THREE(0.00)[4];
	RCPT_COUNT_TWO(0.00)[2];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::433:received];
	ARC_NA(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	FREEMAIL_FROM(0.00)[gmail.com];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	MID_RHS_MATCH_FROM(0.00)[];
	TAGGED_RCPT(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	ASN(0.00)[asn:7247, ipnet:198.137.202.0/24, country:US];
	FORGED_SENDER_MAILLIST(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: 687B62024B9
X-Rspamd-Server: mx1
X-Stat-Signature: 5df6i49695sdd8y5oou71k61m3xyeyqn

glibc 2.43 provides a C23 type-generic strchr() overload when
_GNU_SOURCE is defined, which barebox preincludes for all host programs
via scripts/include/defines.h. With the const-qualified input, the
generic returns a const char *, so assigning it to char * discards the
qualifier. GCC 16 rejects this with -Werror=discarded-qualifiers, and
every randconfig build that enables CONFIG_WERROR fails while building
the kconfig bootstrap:

  scripts/kconfig/confdata.c:422:27: error: assignment discards
  'const' qualifier from pointer target type [-Werror=discarded-qualifiers]

sym_name is declared const char * but is never used as a string literal
and strchr() only takes its input for reading, so make it a plain char *
like the neighbouring p and val. That keeps the result assignable to p,
which is dereferenced to split the line in place.

Fixes: 243abef11b8f ("kconfig: sync with Linux v6.18")
Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 scripts/kconfig/confdata.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/scripts/kconfig/confdata.c b/scripts/kconfig/confdata.c
index 9599a04088..b9c519ac5f 100644
--- a/scripts/kconfig/confdata.c
+++ b/scripts/kconfig/confdata.c
@@ -322,10 +322,10 @@ int conf_read_simple(const char *name, int def)
 	FILE *in = NULL;
 	char   *line = NULL;
 	size_t  line_asize = 0;
-	char *p, *val;
+	char *p, *val, *sym_name;
 	struct symbol *sym;
 	int def_flags;
-	const char *warn_unknown, *sym_name;
+	const char *warn_unknown;
 
 	warn_unknown = getenv("KCONFIG_WARN_UNKNOWN_SYMBOLS");
 	if (name) {
-- 
2.54.0



