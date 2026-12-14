Delivery-date: Mon, 14 Dec 2026 15:17:11 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xd6rX-001ufI-1x
	for lore@lore.pengutronix.de;
	Mon, 14 Dec 2026 15:17:11 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 2010D20216D
	for <lore@pengutronix.de>; Mon, 14 Dec 2026 15:17:11 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="b9EOL58/";
	dkim=pass header.d=gmail.com header.s=20260707 header.b=fqdpoiFK;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797257831;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=7xRFqw2ZK025bK8Uw071EOBU2EMSTRE/J7qeq7WY7oU=;
	b=fCTScbATL6yiRPGKe3IGW4ZOmwF/7mRersovcCj3CmT/CUNMZ724/bhnaAbGqknrhxo6H+
	Cytp2nhCzpXOgWCYMAZHWjTENsz9RTxH5rtEf+C9r3w8MGz651uQeNhwlB2XP0ODFb75nn
	0qaUoRzznQJr2zUXFmh+6cHoSlw2FPqy/PFT1UAW6yjMivkovC3b22ZYQfI5NE66A7oaUb
	W8+eDzHt7We2kyRoZ8MPEMfzhj5pm5QS1TXGIKLFj1YkPM+WzFUQiFAAx0vuxPr0ess2py
	K+a2HkkfM3SUvtU9At8Ob3I8a5wZ+WSyaa6IlTz7GH3GIE65YNE2FjweUSLXDg==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="b9EOL58/";
	dkim=pass header.d=gmail.com header.s=20260707 header.b=fqdpoiFK;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797257831; a=rsa-sha256;
	cv=none;
	b=KSPfEmX0Ygszno+GgNzQ+LtO5lq1aGDhDSf5LV4DW5rAOvspI8QbRE4iq8wZj71NGlCNlY
	uk0M/P7u7L7M4ypMCNXswqD1WubhesczL+HUdfJrOZw3kFDQ4csAWAyUPCw4t2Lvj6zWtm
	J1GPU8MwjnTuPnr/VVeC7NhqmYtoaCud0fu0RGwyFWGvdydpvzeJn7SnEac5AOxIxnun7p
	0moglZ4bx7+k0RK9Vl6aEOnnjZoQkXCgvqVCB0Zlmoo1Ty2Xs0g6yIC1/dgrVihmDM7pOO
	C43K3Pkpg/xQtaR3x5hVux7SD0eP4dso3NqF4xQvyI1DxNrA7u+go2dIT0PbfA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7xRFqw2ZK025bK8Uw071EOBU2EMSTRE/J7qeq7WY7oU=; b=b9EOL58/MeLnp5
	jidHIVPdnqc0KHQImabjaWO3FAbzKEqPCzhNoiq9fTSGJfJ2XirETK4PDHP3u05G6kKreW1Z3hiXc
	iK9R/kzeKz3RJkR4XC8+T8IuBkJEGgC0XQKoWg2MWqfIv9uPKoqGNkDCltOarcrtXpB1bvaL9MNVC
	8iNH1wyBts8UbroIYmEi644+iIpxog53o7zMe0h0nTCR7nNUsf266/8ypHtM0tCmxk3p8Va358gWr
	G36M12LEujC3BHIBA25GEkwhKOtWAphkU5RRdryrB37naSMe56H26byYjj8Cpltrq1/wYDdrLbVe8
	XNCEM2iAaAAxcMHF08eA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6qW-00000007nNF-0N6W;
	Mon, 14 Dec 2026 14:16:08 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6qU-00000007nLd-1JWd
	for barebox@lists.infradead.org;
	Mon, 14 Dec 2026 14:16:07 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso30938235e9.1
        for <barebox@lists.infradead.org>; Mon, 14 Dec 2026 06:16:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797257765; x=1797862565; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7xRFqw2ZK025bK8Uw071EOBU2EMSTRE/J7qeq7WY7oU=;
        b=fqdpoiFKxy5HI80u5FRAkAFx4lUuYBEqceHnsbYfhN+Y3LzDYsxeTvjbxsO9tTd7Wu
         Lh1uWXPKCuGus8OeoP/wfs6aICL15pOnalxkKGROyj7LSBrYgdQ8wCWROn2aaE6GS3It
         ZWjzBGNCFhX8sFFiUW81pKJAWujmaFw0HLbZYr6Y/FIRu9Uc2QigQV258ubRKJemuDz0
         JcnwmtSg0ZA8s/fgKOwDxCjdAo9ZMlny2QXq9q8tgRJSGYItzHI0SLofhgK3n1Zo0NER
         f2pnFVf/Q5pF7+GRKueCP862eT6hU4yxhrYVetWi0neUvZMP6FGtTZb8hXVKu48BEm0H
         l8AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257765; x=1797862565;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7xRFqw2ZK025bK8Uw071EOBU2EMSTRE/J7qeq7WY7oU=;
        b=nsvyDxyyBb5ymj0kWkLbc0Q2dRkFgtW3Tv+KBr5xapVEuCDsWV4hgvbvsvQ5eYzxim
         efVyMIthZD6YU62FQAON7FPGA+jTawqz+RH/y/g1AI39BOHXpSDk82wx34IWS5CkEXti
         1V6tlYx75k/byF8BDVIFtEb5hrUppu27g91Pg7EW2BBuURD9vPuiD9qoh890wk7Ep9hY
         AlANIoJTqcduWSPTxH0Lwqnei+K/D9AkEmT2Fumf+CZLOjKAdrHxSWmlqQaHG8AkVf1X
         EjgNOZNS+gMkN52/LmfwlrWvpyZ26JEmv5s1TzxLY0qRahZXwe+cZKNpvRXAbWDzcJCA
         N1Cw==
X-Gm-Message-State: APuU4Z/Nr6L8HbDKDnwc0hmB+NePezyDPeWm2TE7Qm4j0ZPllB3aEJFc
	KNWlZ56HtNSzIl4kVPfssoeYUqNNrHS/R759gUrJa5ooyrYgQkGCdAoMrzQNvAiMY8E=
X-Gm-Gg: AZFdTZc1Z4fDk447eIECGY1b/dFVQJyQVnUKmWAqH+sUfqfOX70M5zS4lLMXSR2PW6l
	Qxf/eV6Zx7Rob4oJRIwtsE8PjqQUmINwPUHaVcq6EOP6RLBmZH5ESe6Fgr63KTIcWLjeKCM80x4
	L0CGi7JHzn5gsQmz+KW6N73DX7mGdlKAGm3l06ha0Bkg6EXQMGzVAe2BEVcB+f+7QWymwYmN9BH
	wj0/vwxaxWr5aqa0ZYHzuBu51Xp2EWAy+dTzaDrMKu45Qx6E7rpIVoCusVHmoQLy/WaW6983Upt
	nUm45xwxU6dGXk3pwk9GHtulv8U0GnQMrmJOMgk6MUTbCMSidP96NjanmmgHecn2OeQknqEokkf
	ksirPhj2XNs9rBSvsNpxm8pP0xIzVM7fAvR+wiA1pi+SXqcdnQ0CHa6yCJa0MeB7eyVTGUWl4oB
	Ng146rzJh0Z2//p+1CQWHbBEFX+i6LBAIAAy8X/GH24ZnAVgRCgWGxjm1/sdtjaQ2/5D3Hn1bCb
	HdrHpTQrndH9n9gc6Kg4a/zOBXTzaR9eo1Bcyd1ycDnYPUmV+/OGTlZG3foK3CEJwqO0DX9+Rt6
	P8Pi6Oi/TZ6q/jYy4Lhp7jO4UWfhbuu/L7G8MZ5P+sJf4SXjQzONwWEG7o4TJCewn6HSNNh4Phq
	urEL9EAn2Q/tXzNY=
X-Received: by 2002:a05:600c:3b0e:b0:4bc:316f:8cac with SMTP id 5b1f17b1804b1-4bc34d44becmr135416705e9.5.1797257764625;
        Mon, 14 Dec 2026 06:16:04 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm1527025e9.8.2026.12.14.06.16.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:16:04 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 1/8] of: overlay: check for FIT support before using bootm state
Date: Mon, 14 Dec 2026 17:15:51 +0300
Message-ID: <20261214141558.395767-2-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214141558.395767-1-eagle.alexander923@gmail.com>
References: <20261214141558.395767-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_061606_367123_5D29A1BA 
X-CRM114-Status: GOOD (  11.99  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  of_overlay_global_fixup_fit() calls bootm_get_verify_mode()
    in its initializer, before the IS_ENABLED(CONFIG_FITIMAGE) check that rejects
    FIT based overlays when FIT support is compiled out. The call [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:32f listed in]
                             [list.dnswl.org]
 -0.0 SPF_PASS               SPF: sender matches SPF record
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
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
X-Rspamd-Queue-Id: 2010D20216D
X-Rspamd-Server: mx1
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::32f:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Stat-Signature: wk9fcjwm16mro4phxnjih49ei41u8bk9

of_overlay_global_fixup_fit() calls bootm_get_verify_mode() in its
initializer, before the IS_ENABLED(CONFIG_FITIMAGE) check that rejects
FIT based overlays when FIT support is compiled out.  The call is
therefore emitted even in configs that have neither FITIMAGE nor BOOTM,
and the build fails to link:

  drivers/of/overlay.o: in function `of_overlay_global_fixup':
  overlay.c:(.text+0x10b8): undefined reference to `bootm_get_verify_mode'

bootm_get_verify_mode() lives in common/bootm.c and FITIMAGE is only
selectable through BOOTM_FITIMAGE, which depends on BOOTM, so the runtime
check is sufficient: move it before the verify mode is read.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/of/overlay.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/of/overlay.c b/drivers/of/overlay.c
index 206f757c46..3f09c0c8f4 100644
--- a/drivers/of/overlay.c
+++ b/drivers/of/overlay.c
@@ -682,9 +682,9 @@ static bool of_overlay_valid_config(struct fit_handle *fit,
 static int of_overlay_global_fixup_fit(struct device_node *root,
 				       const char *fit_path)
 {
-	enum bootm_verify verify = bootm_get_verify_mode();
 	struct device_node *conf_node;
 	struct fit_handle *fit;
+	enum bootm_verify verify;
 	int ret = 0;
 
 	if (!IS_ENABLED(CONFIG_FITIMAGE)) {
@@ -692,6 +692,8 @@ static int of_overlay_global_fixup_fit(struct device_node *root,
 		return -EINVAL;
 	}
 
+	verify = bootm_get_verify_mode();
+
 	fit = fit_open(fit_path, 0, verify);
 	if (IS_ERR(fit)) {
 		pr_err("Loading FIT image %s failed with: %pe\n", fit_path, fit);
-- 
2.56.1



