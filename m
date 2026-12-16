Delivery-date: Wed, 16 Dec 2026 16:23:32 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdqqq-002bYn-1G
	for lore@lore.pengutronix.de;
	Wed, 16 Dec 2026 16:23:32 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id CF92F205B48
	for <lore@pengutronix.de>; Wed, 16 Dec 2026 16:23:27 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=HN3pRD8a;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=Wanb5IST;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797434608;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=VkggTjlvYhOx/p8ThBjwLO+HvgDjlKiraUvgcuMCmR0=;
	b=WD43R2VfHn3DtYn0HD5Gelsr9OkPMVvg4No5ZDi8jXhFzK2eG92An4Z3VHZfba/jKoTAep
	c0zickmzGf446/6+QyiWevTzlOSvQPpk3J57zwqI8eKPF1IcrA99RG/V/6DkmIJuXhj1pa
	sO2cmTkoG4jzF5TeOkgNSuYs018iP5om2LbVKtodr/RBTQfyDkN+UR1r3QUhfEBYIGb3pY
	sgwyem5tg9C0gJ1SdZJS/QAx9HPPd2Gsp38dE7HvyaC2neTVEM/bbpof79uI/wWKMvN6sg
	A0HX4Xs926fNen4LslD5x/cQn7Z34o4XIP6qbwbemIzL1aUgjVSzbKn5yDpPtA==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=HN3pRD8a;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=Wanb5IST;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797434608; a=rsa-sha256;
	cv=pass;
	b=OU4gKiPYhUs3NZazJm6ZdrBpSjn8HXsXJubMkeQm6b9xdM1y57V8fPbALqDv/2YI5DTxj/
	BbKHUP5veaKNCSwgaFDz2eMqBIMVwl/1eeE52qLZz7SiTzPHvixD4oIqjE4ZwBxg/QPMcl
	ctDjz0I51egWQtykSJdp2hkXLtHOF8+9B3XadMPtYbZPn8fuguCkuayvi0x8NBBk+p+DBk
	4hT7pvstYQ3OBcQRu/FVlj8ms/1duTuBZD9p18+jxOBuCkXAiS+4fdaYig9QQVZtHPC14s
	ZyeR6jLD/RpVhYWTYxZriF2Dfad+LIRZ0unF9mfWOBQ4KwLJpvSRpiIm1T3rXQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=VkggTjlvYhOx/p8ThBjwLO+HvgDjlKiraUvgcuMCmR0=; b=HN3pRD8aQehhU8ir3TN9gKBrjz
	IBvC/xDkmDxBlj/gD63yO38zcmPZdm658bachGX6Tf1bUHhAtZF4sW9oIS+0/YFwnD0Q2tVtC2/cT
	nQwswj0iYGsg/5HTfL89jW9R59GCScBQbmTs5zYyT1F2soxiuhLiXrnYv7/WlmDHzgNr5hW8Ur4i5
	ILSDlCQ7v6LWd5wzGS1Oy8Bf68wXColPJv8yXUW7rwixZoHGT57J92rskBw5sY0RS+STI1F1tp//a
	dDFR453Cp/7/dFaUucPFVc4bK2hrQa4pd8PB8/kDgi/usT69i9bFFbw4tM8DZ0F52sL11WV2hdG5L
	Frx4JeIg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqpR-0000000EAtq-2Myj;
	Wed, 16 Dec 2026 15:22:05 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqpJ-0000000EAtP-422Y
	for barebox@lists.infradead.org;
	Wed, 16 Dec 2026 15:22:03 +0000
Received: from dude05.red.stw.pengutronix.de (dude05.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::54])
	(Authenticated sender: relay-from-dude05.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 4EEEA201A2A;
	Wed, 16 Dec 2026 16:21:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797434511;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=VkggTjlvYhOx/p8ThBjwLO+HvgDjlKiraUvgcuMCmR0=;
	b=Wanb5ISTZ6A0DNttygNrftNJJHCe4d5OcKaNAc0l6qIH5rxahnttyucgctU4p/Hj9NS6dc
	gI5O+1nEtxJC+0scG/6ChErqOOWeHkwHxFlwN37MWu9udFHJSDjl63f87Mf76aPQExDu7Q
	z1SdiSvw5ekuRROdhHgsN6bZBJwDcOKtAOwPKe7Y4kBls0ghuiQWNfaD6Pv0sjTMowrgem
	NNghFmso06gPHKtL5YZHCA2Sgj3zpNciA8GvzCCGcvN5bD3PdSJtosmVrjeKAm4rNXtTfq
	dTim5F/hu6jUyyYbb9Evck735beA+9IGNN2ZBTMGd8anrxmdW7wHmqQriizDqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797434511;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=VkggTjlvYhOx/p8ThBjwLO+HvgDjlKiraUvgcuMCmR0=;
	b=O8leNlMaUQkIpDeah1CFQIfE3uZbnuUAdwpT4Ae9/4An56GdQeGBJKOC/mmE7GyOTygM+w
	hAP29VBQg8VVDOwKzBkVXCqaCGWla2vakBru1aPSfCritx7M9wYJNGaBEkkLWapdyX62+D
	dzo36bu0xNR378bzLGWwR8Alw9718no/6vSD9ai439Ak+GGGijP5rMmCA3krN5SkMId2NK
	BMZsNFk/Lxr2lcrAn3LHQRwV4TWep6b8Y4zeRpcSr2gfDgCHDTGkOxW/ji/OKv/SkUk0CR
	AeyQ+bm+2KdfTOd4xUrmSXYD4vol6TGgTpCS6MvFvC6mUD1oyGz2Z+PLSz/GHw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude05.red.stw.pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797434511; a=rsa-sha256;
	cv=none;
	b=RUDsCGJ+3oVlpVykwATlCf+0x0SuASSlICa/4crrvpMM7EkRY39sQaf4TXOJw1vChAkEG3
	mF9NVc6vFHLEkAWKqNs06i1NLbr6QXp6WP9wU9obk0M3kFkhy1UuH/Rm7ZXvHlNf6SeHc7
	0nBXs6nzooQMVNfIy1hPKQg9fUOe+N7uW5rlVZONUu4Yq0kXQPhKHmMqOtBeMzH//5exeH
	GFqxvYmJndbQSTv88kA2N4JDcGXCEIuWow+fT7vuj+qqQQlmvCHZ2jYBeesDPFrnK3sJ18
	ZIx5cggF8teJCHA0FNc3PK6/Liog0mHtfw28TVcLVzv/YuJgI+uux2KZpXSIEQ==
Received: from dude05.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude05.red.stw.pengutronix.de (Postfix) with ESMTP id 39A977413B9;
	Wed, 16 Dec 2026 16:21:51 +0100 (CET)
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
To: barebox@lists.infradead.org
Cc: Ahmad Fatoum <a.fatoum@pengutronix.de>
Subject: [PATCH] globalvar: propagate dev_set_param return value from globalvar_set*
Date: Wed, 16 Dec 2026 16:21:48 +0100
Message-ID: <20261216152150.2360993-1-a.fatoum@pengutronix.de>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_072158_405533_CC5220A9 
X-CRM114-Status: GOOD (  10.72  )
X-Spam-Score: -2.8 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  dev_set_param() already returns an error code, which can be
    useful for non-simple globalvars. Propagate it out of globalvar_set and globalvar_set_match
    as well for use in board code. Signed-off-by: Ahmad Fatoum <a.fatoum@pengutronix.de>
    --- common/globalvar.c | 17 ++++++++++++----- include/globalvar.h | 8 ++++----
    2 files changed, 16 insertions(+), 9 deletions(-) 
 
 Content analysis details:   (-2.8 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 URIBL_BLOCKED          ADMINISTRATOR NOTICE: The query to URIBL was blocked.
                             See
                             http://wiki.apache.org/spamassassin/DnsBlocklists#dnsbl-block
                              for more information.
                             [URI: pengutronix.de]
 -0.7 RCVD_IN_DNSWL_LOW      RBL: Sender listed at https://www.dnswl.org/, low
                             trust
                             [185.203.200.13 listed in list.dnswl.org]
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.0 DMARC_MISSING          Missing DMARC policy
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
X-Rspamd-Queue-Id: CF92F205B48
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-63.21 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	MID_CONTAINS_FROM(1.00)[];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	R_MISSING_CHARSET(0.50)[];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2a0a:edc0:0:1101:1d::54:received,2607:7c80:54:3::133:from];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_IN_DNSWL_LOW(-0.10)[185.203.200.13:received];
	HAS_LIST_UNSUB(-0.01)[];
	RCPT_COUNT_TWO(0.00)[2];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	MIME_TRACE(0.00)[0:+];
	DMARC_NA(0.00)[pengutronix.de];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_THREE(0.00)[4];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	RCVD_TLS_LAST(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: ndzk8xemhgsb7tq7bdkjdq9p798fw741

dev_set_param() already returns an error code, which can be useful
for non-simple globalvars. Propagate it out of globalvar_set and
globalvar_set_match as well for use in board code.

Signed-off-by: Ahmad Fatoum <a.fatoum@pengutronix.de>
---
 common/globalvar.c  | 17 ++++++++++++-----
 include/globalvar.h |  8 ++++----
 2 files changed, 16 insertions(+), 9 deletions(-)

diff --git a/common/globalvar.c b/common/globalvar.c
index 4b56c1b5edaa..1d7c5d431bc6 100644
--- a/common/globalvar.c
+++ b/common/globalvar.c
@@ -450,14 +450,21 @@ char *globalvar_get_match(const char *match, const char *separator)
 	return val;
 }
 
-void globalvar_set_match(const char *match, const char *val)
+int globalvar_set_match(const char *match, const char *val)
 {
 	struct param_d *param;
+	int ret, err = 0;
 
 	dev_for_each_param(&global_device, param) {
-		if (!strncmp(match, param->name, strlen(match)))
-			dev_set_param(&global_device, param->name, val);
+		if (strncmp(match, param->name, strlen(match)))
+		    continue;
+
+		ret = dev_set_param(&global_device, param->name, val);
+		if (ret)
+			err = ret;
 	}
+
+	return err;
 }
 
 struct globalvar_scope_var {
@@ -603,9 +610,9 @@ void globalvar_scope_pop(struct globalvar_scope *scope)
 	free(scope);
 }
 
-void globalvar_set(const char *name, const char *val)
+int globalvar_set(const char *name, const char *val)
 {
-	dev_set_param(&global_device, name, val);
+	return dev_set_param(&global_device, name, val);
 }
 
 static int globalvar_simple_set(struct bobject *bobj, struct param_d *p,
diff --git a/include/globalvar.h b/include/globalvar.h
index 5712bad7f911..fdcbd6792169 100644
--- a/include/globalvar.h
+++ b/include/globalvar.h
@@ -39,8 +39,8 @@ int globalvar_add_simple(const char *name, const char *value);
 
 void globalvar_remove(const char *name);
 char *globalvar_get_match(const char *match, const char *separator);
-void globalvar_set_match(const char *match, const char *val);
-void globalvar_set(const char *name, const char *val);
+int globalvar_set_match(const char *match, const char *val);
+int globalvar_set(const char *name, const char *val);
 
 struct globalvar_scope *__globalvar_scope_push(const char * const *patterns);
 void globalvar_scope_pop(struct globalvar_scope *scope);
@@ -143,9 +143,9 @@ static inline char *globalvar_get_match(const char *match, const char *separator
 	return NULL;
 }
 
-static inline void globalvar_set_match(const char *match, const char *val) {}
+static inline int globalvar_set_match(const char *match, const char *val) { return 0; }
 
-static inline void globalvar_set(const char *name, const char *val) {}
+static inline int globalvar_set(const char *name, const char *val) { return 0; }
 
 static inline struct globalvar_scope *
 __globalvar_scope_push(const char * const *patterns)
-- 
2.47.3



