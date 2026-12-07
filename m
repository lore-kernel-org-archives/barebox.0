Delivery-date: Mon, 07 Dec 2026 08:33:52 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaTEO-007Dli-0c
	for lore@lore.pengutronix.de;
	Mon, 07 Dec 2026 08:33:52 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 94887201A64
	for <lore@pengutronix.de>; Mon, 07 Dec 2026 08:33:51 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=XOl5ge9A;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=EWpcgs3A;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796628831;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=q848TBiz6ayc7drSOJu/pH1IjCteWUUaU1fvKResHxU=;
	b=Pqk79sscut2gACe+sV5JRzBWKyhBXOZIlB3PU+qQCZc3lkLWbfUrO1d4ULN0ZwO1tVBp9G
	UQsB6unwZrvD4ADfyQc/uOJjSjG1YKkDa/FGftoXr816/BlpmTLFegIBu9C4ntloHfwOn6
	tQmAFzJvgulf4sPzcC6AamNItacsxxpUAkS9c3rShyp6dND8MzC77nfPZqZDLNiYAvFQyM
	bjgzAwhAUUF8u/NEFUnpY4NINWGblBxSfgmC+rZuA/nTOXSoj80ribBSLwE83ig4frvEsY
	lIrnJmH2Ye2KMCDvT/7R//h379P3JdRe+dj3hiqwlgmOjhKa/BCKq1mZugIGDg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796628831; a=rsa-sha256;
	cv=none;
	b=TdGL1n6mQb06TpgycnTeaB9C/QLzfpOqRS8MCBTDE0LXHUgkOgUSbbI4EJAy+2xChnb7sN
	zA0NTbib3mZwQcdNzgYU+VX8aJksdXl1DfdDedoo3ytS9ce3iaXldmRd9rUUi8PV6cwFXV
	oWPUA+znTuigs6xi7qwawmZe6ThyAJjSFQXI7CJaOrZcM9zvgXAvxhzYVssyfy7AMKJukL
	m6gmYRcqatnGPFkwhgUT4780xQElc3xzU7UgKK7lC++q6k1yr8CiyTr815nUNF1af0aj3A
	+30XY9kCF6KIi7aw0SfMjtuVEA74GCIaVNV7SDe+dE2TQz4BbJw4V44XAMB7FQ==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=XOl5ge9A;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=EWpcgs3A;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=q848TBiz6ayc7drSOJu/pH1IjCteWUUaU1fvKResHxU=; b=XOl5ge9AZ3/CVB
	jE2PDSpunjRnafcgqb0yG4MfED8193abhmP0BWnvLz9a5nvK5uBX2NlPFltQdYhK3X9I1n9CtaghF
	HjJFZlJ9c7BmrzxMaWRpVE91M8z+xAAnxOEs+k86Tw6p3zR1sTVGilVJ2x7rPDiF15NUGMSKb3rMr
	SAFwUmwYELYexvlnxHs9GJHuKPTeap0zC8YSzcT7wbiAr1bBtws+evcIKkc0Z4o0UP0CNydhlnfkr
	fWZPjmK49tNorcQfE7j9dcmn3F+JCoBfYb8i6dV7t0Q+Q1YcTwvmvSvGefUJXA3x2BQ0Pz9zJ9i4o
	x6AnHiXNhkRasmeX7tzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTDG-00000004oO7-3n4q;
	Mon, 07 Dec 2026 07:32:42 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTDC-00000004oKl-3fCa
	for barebox@lists.infradead.org;
	Mon, 07 Dec 2026 07:32:40 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso34795585e9.0
        for <barebox@lists.infradead.org>; Sun, 06 Dec 2026 23:32:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796628757; x=1797233557; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q848TBiz6ayc7drSOJu/pH1IjCteWUUaU1fvKResHxU=;
        b=EWpcgs3AC2mqEtEYVAx3oGTRWyXDYMuo/Hl5Y2Rc3Xl+CHlTtVOWt8qWWh8YZcJfoE
         hpXa1ZQ2j9dTH/xWO65tyD53YW3Fdx239mScq+S9t09bspMB/Zzkcw/U0qivzOFK3Cwv
         T+sN1a03cnuaideJThL8ecHK3Gb0iYkegRjTXMIhjLk78gb8UBz9acRVEHiMblZvfiDk
         0C1sPr0M2Tmp5dg72mZksspCBeyBTS+1aHUBoLWs0Ycyh9FptEi4+ty+eTkoCG9RWIsC
         EmrCqu7V2Frnuh1yDFAY37/OeWgXuTNCnVplEf/RBX2/3JImf2Txly/jbzZmrykVnnFc
         B9Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796628757; x=1797233557;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q848TBiz6ayc7drSOJu/pH1IjCteWUUaU1fvKResHxU=;
        b=2piSldlA0dVkGvaPec87gc4JVJbcdFktvT4apwSXhCSNWq5bJ7hK1hancuspqoPlSZ
         uOYo3tRMUvreABusj2KwL8Twy6OYvFy158GTubLohKCVydVN6aNvdC4L+/7NybY7S11O
         pjt1qiBCogw/6sx38wO8t6KcTtkPjdw4Kkr0yanGYNExbNJFhIrlk90Hd40FD4C+4BTH
         Mn7Up0VJWLDGP8/FJA/AB5D/OE36tK3P0jcMZujlkJIF4oFC2KuV+pRZWxMywkONJXyv
         8LrbC4nRdlLY2MDtghyVyFE7M1/albqkxxd2STs1d6YxoR6BCqGwNqZPhOOAhccugzy7
         Q2ew==
X-Gm-Message-State: APuU4Z/o/8w1MPgFPTCiIEXSI70JO5aC+AaJ2VV7MuqFlRVITdyZj3+D
	mf8A6Ycy4YSuMxkHLPGUi3rkSRPOipTAd4IDAKHboE3xpUJZXfzsdH+s+NVbKJxe+cY=
X-Gm-Gg: AZFdTZfC1SZWGos7XXqPmXGJiQ9jMl3WDWtiQzGsJFHagyfW3KALsMLz2qN23pV8LOp
	PruBdX8GR1/yZq9t6P7CkvAAFESdhYR1KbqTD0yvIsiVlQqZJnRDwD+EUTSWIDAri853PT+w6Lp
	Pa8PwaBVeSsn/fluiQ0LylojHsEeqXwZ6hFDOyehoDhYiEeT3YXO1ipQutYby4CjXrNmEyDf+ov
	8nS3MlYJYisrSdlLUxqCiNFjG9k+YncQVxqNK8/BipmV/uplDInwHCFv6Cvl9mhRsYRIOsyD3sm
	Q2OhsglYB/aaQzu4HC5XVzrI7aeDDyIMtbQJfD+RPWG7/IO+vAY6MtO6hQ61jtFu7volbns37yG
	eJ5emv8ncMWwAdsOeOlVZqkgIwCDP3+2Nplc+VoWYpH7YO2A7rmg3ohuBiIUu9wooDhm5sUkkVZ
	d3sNfd0L6EXQpStJzhX9L+4dwjpWQuYTqEmies9zCWFZbNfO/7JfipODBN2rPW+IqkO9UdHH5Fm
	hm+O5GoI8hT+I0ORbwlAfUuND5touOwj9NTlDJU3qIgHAkGkAf3VCSJ63p6CnZOt2OW+Og0PELj
	+V89uYEoPtN1NLf59HUoYaVZGSTOr9jx3ceaRR4=
X-Received: by 2002:a05:600c:4e52:b0:4b4:a551:681a with SMTP id 5b1f17b1804b1-4bbeb8512bemr205062605e9.3.1796628757221;
        Sun, 06 Dec 2026 23:32:37 -0800 (PST)
Received: from shc.sknt.ru ([188.243.23.53])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm402947835e9.14.2026.12.06.23.32.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:32:36 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 2/3] commands: bfetch: don't print a NULL user or hostname
Date: Mon,  7 Dec 2026 10:32:27 +0300
Message-ID: <20261207073228.262515-3-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207073228.262515-1-eagle.alexander923@gmail.com>
References: <20261207073228.262515-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_233239_400476_0C96F92D 
X-CRM114-Status: GOOD (  10.99  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  print_header() prints the login line as "user@hostname" from
    the global user and hostname variables. globalvar_get() returns NULL when
    the variable is not set, and both are optional: global.user is on [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:329 listed in]
                             [list.dnswl.org]
 -0.0 SPF_PASS               SPF: sender matches SPF record
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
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
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::329:received];
	ARC_NA(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FREEMAIL_FROM(0.00)[gmail.com];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	MID_RHS_MATCH_FROM(0.00)[];
	TAGGED_RCPT(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	RECEIVED_SPAMHAUS_PBL(0.00)[188.243.23.53:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: 94887201A64
X-Rspamd-Server: mx1
X-Stat-Signature: wubdw7sqf7u3hrjzynyofqc7ritjjfb1

print_header() prints the login line as "user@hostname" from the global
user and hostname variables.  globalvar_get() returns NULL when the
variable is not set, and both are optional: global.user is only filled by
common/boot.c from an environment variable, so a board that never sets it
gets a NULL argument for %s.

gcc 16 rejects that with -Werror=format-overflow=:

  commands/bfetch.c:58:19: error: '%s' directive argument is null

Fall back to an empty string, the same way common/devboot.c already does
for the very same two variables.  size is computed from the same values
with ?: "" already, so the header stays correctly sized.

Fixes: 99285b2c3dfb ("commands: introduce bfetch command")
Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 commands/bfetch.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/commands/bfetch.c b/commands/bfetch.c
index 81196e0926..1cee45575b 100644
--- a/commands/bfetch.c
+++ b/commands/bfetch.c
@@ -211,7 +211,8 @@ static void print_header(unsigned *line)
 
 	logo(line);
 	printf(DARK_RED "%s" RESET "@" DARK_RED "%s" RESET "\n",
-		      globalvar_get("user"), globalvar_get("hostname"));
+		      globalvar_get("user") ?: "",
+		      globalvar_get("hostname") ?: "");
 	size += strlen(globalvar_get("user") ?: "");
 	size++;
 	size += strlen(globalvar_get("hostname") ?: "");
-- 
2.54.0



