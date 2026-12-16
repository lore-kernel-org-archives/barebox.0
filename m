Delivery-date: Wed, 16 Dec 2026 10:48:15 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdlcN-002WCC-1u
	for lore@lore.pengutronix.de;
	Wed, 16 Dec 2026 10:48:15 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id CB32720128A
	for <lore@pengutronix.de>; Wed, 16 Dec 2026 10:48:14 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=rQQs2QOH;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=aEL3ts1L;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797414495;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=n0LoHnzV1mM7bIFHeEavqjkjwdfSvSB+jy57LDJO0Fk=;
	b=b15sVikZxcC0ING+EsDpiqU5UBOT0K57w2zCjDblK/eGeqcqQU06jc9Yi4k1X9TfAJsJLa
	IaM3nfOlevwlFpRdyusiU9tjMHD5nwQ4C7Xci4IJ/RpxLjbD1iwKB5HDL4+fvYLF92pYwV
	Sd5T+bYAQX9Ee0UZ+3rC8vhb2NiwnxE5A/IXNCQJGQhs62YgPOggsqSr5MM/kqNDaDjJW6
	usXDN+2UQC+EKMGFYv72JT4crkCGmdZFppQ4V9UjkUUx3EUHCyrtXd16yKNH7h3lxI7fRg
	uOZ6/m3IYxNMpCYVHdGGa98ZZkRXTTTJvnmshyACb+YwNsmRKKe3Z1nui3m/jA==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=rQQs2QOH;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=aEL3ts1L;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797414495; a=rsa-sha256;
	cv=none;
	b=Y0zUR6Jj062V51D90r3upZlfj3IdwRkocX0nqfNBFlq0dG2hu7oJ2J12ScH9z3xx4sl1/w
	UdAOCtFdFkK1rHa/1Ak71ok1r/rdvFALxtBV2AaXPTSSYSI5WyIn2bHx156BeJCcGlJSiD
	RP++6wLkD3GU2DaVNOTd5DSCNiE/2wLzgurET3b+DmCY+6r19k1hOxxXb4RtIhgaMjwFqO
	JXbcj6rrHK5/ZTNB7gLlaoxC8sR6fGvk18dmm7aAHVDtLk8cYTNqzatRHx79rcI0DcD6hm
	Vbc+P7ZI+MuXduu9s5NHMMsKcGyTC/bAda04Hl9i9Vy2B8H1Od4V5Inc5YE6xA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=n0LoHnzV1mM7bIFHeEavqjkjwdfSvSB+jy57LDJO0Fk=; b=rQQs2QOHEtSYZF
	Hjn0Pwd/IPnven/jibnGTvaLv3uTBoibkD7zmz2v+peAnPUis2DPUqcD9a/jxajpw8xeOp0wpBkbZ
	k0hXYjFtAEPYaQGi95jjzC50N9Xfu4LzjVRRUJmXO7wcTd7BWW+K8utP8qrot/X9V8h8ZLU1CUrYr
	vZAqoRvcy4EkFoW4Uh4x+tNwOQD8AYsOu8VhQf7JR5+LX/LrMKLbblYuN0laqzOhxtWGfz1jkVcp4
	OaupZ7zrQabNMCnvBrUaAZF2ULGXhWeVVie/IbdKj1jLMotofkPA16yX9MMav/qQbL9KEjOGnz90u
	o9QSd/niBR4DS9mZcbYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdl4u-0000000D5rK-0CuL;
	Wed, 16 Dec 2026 09:13:40 +0000
Received: from mail-lj1-x236.google.com ([2a00:1450:4864:20::236])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdl4r-0000000D5pT-2SUG
	for barebox@lists.infradead.org;
	Wed, 16 Dec 2026 09:13:38 +0000
Received: by mail-lj1-x236.google.com with SMTP id 38308e7fff4ca-3b0399a8e99so16307331fa.3
        for <barebox@lists.infradead.org>; Wed, 16 Dec 2026 01:13:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797412416; x=1798017216; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n0LoHnzV1mM7bIFHeEavqjkjwdfSvSB+jy57LDJO0Fk=;
        b=aEL3ts1Lrt4a2B3hSdKCTQ9oGUjX+KsoW9xIMcrO3CKarDuw4RtHS00z/+9lswpvA1
         0/NuyU5SoEHWL+CzKMzl7ITHUea1u23tSn46nV8nvvKpgMcEPNTwcyOvu4bJ+kTVPHNr
         DEySq0z6i6eUn26EsqI4zsv8BA6Mh9skhCNlGcz5IS8vQ3bwivWK5Td2WvwhNmwI/Ga2
         cy5vq713SGAfdPitdUP2MyoKQGQdc2u47oSGVHy/36OpdI14TpgCW0uGcgGqM+ul/Wt4
         wamAKkDtrKTm0yeWL1VVgu6vZ99SMiUmSc9CvCgVfG4bCQgkJ/k0A+6eIs20MFW9reRi
         /TXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797412416; x=1798017216;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n0LoHnzV1mM7bIFHeEavqjkjwdfSvSB+jy57LDJO0Fk=;
        b=mJwFEpGFNoU2asrM8Yo6z84LO/eOw+pKlSkvpmb6GfSjku0v1c+t9ptZvQnFP+JM5z
         y8GbXLKx3YqU894x7xz1LQcstnGFfVbB3FtbTx7nEKJpjs4ZVTJlMXdWqwIxuMVQdNXe
         wKdx9T2WG75eDTSy2+SkX1YfLlMd9R2gxojcvnWiCXyckL++/qb7yH3v8lONrSjJqwJG
         V0jD13RjuMtpjNgXbrJxLHTW3gK01kfH0Hu3ep1hvBUr7L4zoCbigvqG4Zms/WmUW2kA
         lG4tH5nO1HH0CFBlSPvabo1m/xSqswRoSFZZ912FXwIPTQifCDp/17styib6qjTsQvE8
         Bj6g==
X-Gm-Message-State: AB4q+uEXW9zkkzSTpHxu5CDvSalBBQ5AYD72Ehc5yRwYetlC1nX2wy3U
	AAtq1eNvtaTTn1TFv0qkqqwIPFVe1sEOWqGFkdrr8iifzm5gPQfnYTWqSU1wNUtt
X-Gm-Gg: AZFdTZeV0KXG+X7qxnwra+kr/NEnlgcZNFJrDUswGGgJGnHtezgKZKwYWMtpR/jvQTW
	Wc+iaVy1YeZBfhNY0mb6+9uHOx7axF1Uq6YpEK3ik6nb76rZ5H5JYFuJKAfp8a61UJ6gNOkYv9i
	st0QvmVs3o0Apt1kBGDW7QCWnJn8n+oc+d56UMnptK/WKy0/VQZa4xK6rnsa89NELp0chf43Ji2
	fR0iHsn74jdvW4qoqsKKUZyeVSGvEiH0R8CDS8pPynYQALj17Bj0/5Xj8xBXlZPRirP54ZJ1xOs
	eB+TCOnUzFY3/AlM8A05u7u1i0RBHJ2rlPNzK+6s81xgz7U1PBTpoz65dtr+OZUqiAGlFmuqBF8
	1sNmG/1nKmhljsI1ee5uuo0Z87ySUkDbbGoFa8BD7AeQL33jAW6PAxjj/PAEEnxstPV+yLZHxCS
	T/ybH9c78TOpy4c65e9jkcZeAcbjCZvd3gfx0fZqNjTIoy4LZL9EbYzd09EodjaFSJZGo9LU3k3
	f0PNPSRJXJ27NERkvCPVgiZ54h/z37Ykix0ps6GW7p7GXYmYxBMvwaQjDlZHh3byAsxUOoOsQM8
	BPZqq1kp3CBOXZLiTEEH39wohM6MpWczWOW3esVvHibqLe0ss9f0E22Yb0YxdtdV487lhpc51eY
	XLrTRTWXYkmTYn4s=
X-Received: by 2002:a05:651c:a18e:b0:3ac:efa7:24ac with SMTP id 38308e7fff4ca-3b9caaa9ef9mr6663571fa.22.1797412415663;
        Wed, 16 Dec 2026 01:13:35 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de993972sm5097521fa.26.2026.12.16.01.13.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:13:35 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 3/4] tee: optee: register the TEE device only once fully initialized
Date: Wed, 16 Dec 2026 12:13:17 +0300
Message-ID: <20261216091318.3844392-4-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216091318.3844392-1-eagle.alexander923@gmail.com>
References: <20261216091318.3844392-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_011337_640002_D1F7EAEA 
X-CRM114-Status: GOOD (  12.39  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  tee_device_register() publishes the device, so from that moment
    on it can be found by tee_client_open_context() and a context may be opened
    against a struct optee that is not completely set up yet. Open the context
    before registering the device, mirroring the ordering that Linux commit c108feca0a09
    ("optee: register TEE devices only once fully initialized") introduced, and
    unwind in the opposite [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:236 listed in]
                             [list.dnswl.org]
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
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
X-Rspamd-Queue-Id: CB32720128A
X-Rspamd-Server: mx1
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::236:received];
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
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Stat-Signature: gmznkixwdrzqk4abqamgcaamzxhwx1w1

tee_device_register() publishes the device, so from that moment on it can
be found by tee_client_open_context() and a context may be opened against
a struct optee that is not completely set up yet.

Open the context before registering the device, mirroring the ordering
that Linux commit c108feca0a09 ("optee: register TEE devices only once
fully initialized") introduced, and unwind in the opposite order: drop
the device from the list first, then release the context.

This also makes the "if (rc)" check that used to follow "optee->ctx =
ctx" disappear: rc was always zero there, coming from the successful
tee_device_register(), and with the calls swapped the dead branch and its
err_close_ctx label are gone by construction. err_unreg_teedev is no
longer used either.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/tee/optee/smc_abi.c | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/drivers/tee/optee/smc_abi.c b/drivers/tee/optee/smc_abi.c
index 5bbf29c720..a4061be585 100644
--- a/drivers/tee/optee/smc_abi.c
+++ b/drivers/tee/optee/smc_abi.c
@@ -706,16 +706,14 @@ static int optee_probe(struct device *dev)
 	}
 	optee->teedev = teedev;
 
-	rc = tee_device_register(optee->teedev);
-	if (rc)
-		goto err_release_teedev;
-
 	ctx = teedev_open(optee->teedev);
 	if (IS_ERR(ctx)) {
 		rc = PTR_ERR(ctx);
-		goto err_unreg_teedev;
+		goto err_release_teedev;
 	}
 	optee->ctx = ctx;
+
+	rc = tee_device_register(optee->teedev);
 	if (rc)
 		goto err_close_ctx;
 
@@ -728,10 +726,9 @@ static int optee_probe(struct device *dev)
 
 err_optee_unregister_devices:
 	optee_unregister_devices();
+	tee_device_unregister(optee->teedev);
 err_close_ctx:
 	teedev_close_context(ctx);
-err_unreg_teedev:
-	tee_device_unregister(optee->teedev);
 err_release_teedev:
 	tee_device_release(optee->teedev);
 err_free_optee:
-- 
2.56.1



