Delivery-date: Fri, 18 Dec 2026 15:39:59 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeZ7n-003Gfd-1L
	for lore@lore.pengutronix.de;
	Fri, 18 Dec 2026 15:39:59 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id BFBA2205BE0
	for <lore@pengutronix.de>; Fri, 18 Dec 2026 15:39:54 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=1Qeftki9;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=iCNOylcm;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797604795; a=rsa-sha256;
	cv=none;
	b=FxGg6D9sZ/G/CQuWQ8n8oQ4UurWDVDxKUbQ95jhGZ7AIoe6zyDDrGHgi37jZvhzQzbtXWp
	A/2gf4u58tEAeuLfc6IQMMIpU0YKduoyTaIXQd2nCNqRO65XQaf2hS0SPNCYysebpIMtU5
	atW/dzK1yVphM1ZxhbalDFURqNihlhZzOIu8HAVAY9leghABriS6586SuaLFeE0nfPTiAW
	4IZdyOV6tvILI1C5WTZvdG2NKuib1LVWr2YtqcMEn8gDD8acDTQGkqYwW/GuTHOZF+DGkS
	Y405Ry4UkP8OlU5MzXWPGMJ2BQccRQLyQtKG7ZH289V4l1a53qd2ZP2o7TJZ4w==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=1Qeftki9;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=iCNOylcm;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797604795;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=I0NSJ3uy6aaH4SUmbmw6AZk6fh0WLAM6OeQ4hXfzGr0=;
	b=BcR5Et5AE1e70/Od810YTN4okExU0DW1KR0OhAigGt4dyvITXxwzyV2XtTKLAIsjV+YfGy
	k5EKa7LaTCZhbihWWd7DMj1c8xi3IoSvyBCw/O71XF4G3prchoV4NYx0429OJ8Cm5+2Kum
	ukmfzRw8hbqE4ehXnnF7/VsJyObX/BTtB6wCrOv7NhCNh0uez9PPnID5Hahrgaal0PRNz8
	gh5PrP00FKktJX/bUcBLXEQ4Xq+9a5kmKw0ASqKeyszhvPOys7L1kTpqZnIMBlrStn5R05
	EI8zP0Y5N4iUMCrdHoqXqckNa+PKFH1tG6loUvb6mhLeaWazzWbKuV9bDfmGZQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=I0NSJ3uy6aaH4SUmbmw6AZk6fh0WLAM6OeQ4hXfzGr0=; b=1Qeftki9eWXsrg
	2CYyeMg7xrGrVVpW2GmTg2O2O2LHWR4Vog56fG5qPzulxBOe2j6MBG3MHjQsUnA1OREdHkx1z05SC
	1rP2i4IxTg/aI0W33HeXlRZjCR8tduqwDUD+BkOkOCCQE7+jyrRvGnaoKgBqwuIqVT1hkACheOrQ+
	x576e/ZaFOhRSRLcmokGfzUfxcKtHIP5Fn3HXtvwndshd/pRmo3C6IFH1YxMYBdKZGDf4w7tVegZZ
	RbwvX1y0esT8gIQyycQTUp+veBZRfbRhHTI8vP7odY4n4s12yXLhHI3VYhuCPrkuTkZw/CqXtQHNi
	SJChhOJEiN12Zt8/6V5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZ6f-00000002nQm-00Eo;
	Fri, 18 Dec 2026 14:38:49 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZ6a-00000002nIq-3UHG
	for barebox@lists.infradead.org;
	Fri, 18 Dec 2026 14:38:47 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-4ec860521d9so1519344f8f.3
        for <barebox@lists.infradead.org>; Fri, 18 Dec 2026 06:38:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797604723; x=1798209523; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I0NSJ3uy6aaH4SUmbmw6AZk6fh0WLAM6OeQ4hXfzGr0=;
        b=iCNOylcmHvnojxKIoTrjjfU4yKPJUPCyFRt7JX8zPNTvpOSVZAglvcIxWZ9s3Wn4EY
         X9vwKuRoYJykbUpMoXJXvAZP8+QoCd+ViOdaPG/UlqUWZ35G1rPVpb8sRa6VHUm43zUA
         j+c9JMxh8ntyySE8ZFrfP4MeRv7QUo7UGZNd8wjJa/fLZqcERIu2wRgFm10CYgmaEzz1
         /LwOdjoHJU4tmvj/yXUB6ksZWwPfo1Fps4HiWJg23EDo/d8kb1YP2f+casiMAJWsQ5+C
         2OQzIdqnNSTjz56z/+nq1yOXP+BQ0biyVUStroMA0EvwbN3Kff+WtEvcJpn/ZhChFjXg
         A2AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797604723; x=1798209523;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I0NSJ3uy6aaH4SUmbmw6AZk6fh0WLAM6OeQ4hXfzGr0=;
        b=D8Vy+sjfLxPHbmbEnG64meLLpjDVdrA7PCn+j9FiRKVXXfqXzYF8dHbTmDdp/SRDnz
         AxzAMBrnbIjRwhZGEaQwKzYra3g4/jY2M9FLfeQAqhI8k/Wq4ZLamAOXNjmEQEtiLuqW
         2q8z4rzOcXVKYM3CbgA7DHjJ2kHc+oDcpRPB7wrtHqBgzEvs2LvzNofGfaZ57sZDmyAf
         0dn6Wz9hELumjI4/1DlPF9KCkghyYFAkbX6NGv3pAQrpyVpGvXzCa+LOncnlmWdMCmNm
         Qqb9+eCNhRDoM2+h9+dgE8NbvYSjKLyv4YmkgEelD7m873j6VUteOfzn2zCzJDi2jRrf
         wS0g==
X-Gm-Message-State: AB4q+uGfFWPBo74SrrMi3OUQRo8AygqpRcLNuF02dmeeoYRfXk+gfQLl
	hX8l5ki8YOKQcG8HjTPxEBvWZ5FQm5lOlhMtS6srysApf+H8GJd3lFE5L1mpbj/A
X-Gm-Gg: AZFdTZcchwxjN6tLN5E6vHpYB76+BsAqD1K+VQuFnsU8rIpeXG0fvulNNxPK0XkTtJD
	6gU0hRN3G7XXlo+54sbWT0X7HmnFod0KXHmc+CCLcGdSL9z7Fhh0AZ4W+zHCcyOATmZErS8n8ah
	tH2FYWRjhw3iXKKu19dLOXshfKI+fOX4nFEnrmdXr2Kb9U4jhyjxbj8EH8GSYmVkqzx05M6MO8J
	9UiQOBGtD92O5F52IFWQncPuqjlr+W3mawAPw7Y2Jo2YGm5iTah1E4JtlFeZI0ZyjE7RzEQZoaq
	/lgRHHNe9XKDqqpu1I8xpQfLQf2tu2E6BBU7Z4wVA3KlwIwS3OO8xkMZ7S3+5Po6/IzlNEkF1NG
	CfLWC1pzW4otysLQ8vRPvJ+KOucLlxHjBcsKzCGSA9s61lm38OeHxdv5BJo0kNLFnUmqLu6cBos
	X+4MCOHsrXUNHJ2yzBZiXuIuLEKZpz4R0i790yxQRdkeP8ratkI85Mppy2GX8mvS9WtpNDqSEvh
	/5w8VW0xfsFM4OKUVc2PjV1RqsVoy/DSsu28/raNYtE9xngfPQIKgYhoIWfdiXzjlduFKvB0NrU
	7ClwcaXttbU0PEzjN87zzt9Y7Jd8SlImR485yWwIOdIDPQvsAWKYoYxdyhTeAeBNVOdUrEJUe44
	aOCjQKQ4Il2E76migkijYQESd6G8yKMWp5zW8
X-Received: by 2002:a5d:64c9:0:b0:48d:f99d:a0d2 with SMTP id ffacd0b85a97d-4ec1e6125acmr9274794f8f.15.1797604722565;
        Fri, 18 Dec 2026 06:38:42 -0800 (PST)
Received: from gentoo ([185.119.3.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec9c60c76asm9629474f8f.6.2026.12.18.06.38.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:38:41 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 11/13] MIPS: discard the .pdr section in the linker script
Date: Fri, 18 Dec 2026 17:38:18 +0300
Message-ID: <20261218143820.2840195-12-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218143820.2840195-1-eagle.alexander923@gmail.com>
References: <20261218143820.2840195-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_063845_468365_B06C0B58 
X-CRM114-Status: UNSURE (   9.38  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 2.5 (++)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  ld.lld keeps the .pdr section with its contents, so every
   MIPS build with LLVM=1 emits one 'relocation refers to a discarded section'
    warning per function whose .text section was dropped by --gc-secti [...] 
 
 Content analysis details:   (2.5 points, 5.0 required)
 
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
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:436 listed in]
                             [list.dnswl.org]
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  1.0 FORGED_GMAIL_RCVD      'From' gmail.com does not match 'Received' headers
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
X-Rspamd-Queue-Id: BFBA2205BE0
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
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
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
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	DMARC_POLICY_ALLOW(0.00)[gmail.com,none];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::436:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: whc6y341nudbfujsksfwtbjjonzbjnzd

ld.lld keeps the .pdr section with its contents, so every MIPS build
with LLVM=1 emits one 'relocation refers to a discarded section'
warning per function whose .text section was dropped by --gc-sections.
GNU ld produces an empty .pdr and stays quiet.

Linux and U-Boot both discard .pdr in their MIPS linker scripts. Add
the same rule here. The section is not part of any PT_LOAD segment,
so the resulting image is unchanged.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/mips/lib/barebox.lds.S | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/mips/lib/barebox.lds.S b/arch/mips/lib/barebox.lds.S
index da90fe4c2a..7be8c5c705 100644
--- a/arch/mips/lib/barebox.lds.S
+++ b/arch/mips/lib/barebox.lds.S
@@ -67,4 +67,8 @@ SECTIONS
 		. = ALIGN(4);
 		__bss_stop = .;
 	}
+
+	/DISCARD/ : {
+		*(.pdr)
+	}
 }
-- 
2.56.1



