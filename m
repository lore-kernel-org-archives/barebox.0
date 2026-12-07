Delivery-date: Mon, 07 Dec 2026 13:07:31 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaXVD-007I8X-1F
	for lore@lore.pengutronix.de;
	Mon, 07 Dec 2026 13:07:31 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id DC581202228
	for <lore@pengutronix.de>; Mon, 07 Dec 2026 13:07:30 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=RQ9Ve52G;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MWbZM7MT;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 198.137.202.133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796645251;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=rsjiQU5gRKGl0mpzMjiJ9Ibd9OMKPmTeE3OMcd7Xo70=;
	b=LBEX5yAFLcKMWGlWD/SiRXyvtksmIUxMeebcXL5Gn7ZvKE32zwzsPWRlEYvkFWAa8PVTyZ
	2+YFNP8N+Za74+jOhbWz5JkRPVUOgwaCRqAdGh8O1HrtEf01pemGcI99W7C8N4/ol/wW0K
	EiRrzNj8CNSN1XRldF+Spr+wGQ2Mj6FzQIdUfTIlSe/VmwXtbLOkdpJyF9t2B1uBceR4Ni
	wOzsRia66AgoR11GB5qJ2wEWatpmkCroJ1g/IEsldfxVy5ZowqgiSfAVAYKS+pgFPJ53oQ
	wtxcUWBp/Pn/9zBkmhMM0gjbz3RgGtE8YBGYXblZt0epntkMyp2ijj2HtF9u1Q==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796645251; a=rsa-sha256;
	cv=none;
	b=dxtrbcM7SXph9aI83tK9a+9G908gfh+K/12/KQYTs92qgefQ9msrNRN06v4IHGWP2T3+rI
	C4P1nyJcCM/aa5f74G+Ripv2UGIO785w/tdPSSnjVX1hZcC9mVR/KLxHQcaupXf2u3Yb/p
	chdzVAE90mqz80m08kmf9tqf6vh2RtZuA6Xcdbs7VQwxFaKvGXOcisf2MtmIBuAe1IMW6b
	nil2dou2XtD94E6AwRfsASVIQycWlfWlEknKfHBFyVF9T8CXRW0klHWcPRl+LS5iSeOIAb
	eCwQ4t70XLFZArwSQjW9tdn+fgFQnjioe42HWWiUsSz3PNMcEtmDJF78DqeO3g==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=RQ9Ve52G;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MWbZM7MT;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 198.137.202.133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rsjiQU5gRKGl0mpzMjiJ9Ibd9OMKPmTeE3OMcd7Xo70=; b=RQ9Ve52GVYYdmR
	bAZAZ2HVjdc409ZJH+rUfO1CizeOnFMil7g4ApFn6dauDVUqOEa6ON3+qI1da4OyZ4ddfX6zLt+lD
	jIXpNJGInf0DcF9070WtGf15n0prfmu7zZ/b8Gv6BjbeIHCy0MhkYDdLahl6Z0Wrywfd+HSQv3AxA
	0vy4zS3opQMBYgmqxtA0gsE9YPA7/tuykXaPoyBAV0umdJJ+y+ivwW4eid8m5++brHht8ZuE4fK9Y
	vlmpDX9zuRjb1Fd0wMhUxxqkmIRIn4zYfMkpcA1V4mC0bMvD+2Nfo6onfJWYHygq+8FjKD/oet9yk
	NUvmyE+o09Jo/imZyMIQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQi-00000005Vgh-0mUC;
	Mon, 07 Dec 2026 12:02:52 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQa-00000005VQ3-2tOy
	for barebox@lists.infradead.org;
	Mon, 07 Dec 2026 12:02:48 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so2747518f8f.1
        for <barebox@lists.infradead.org>; Mon, 07 Dec 2026 04:02:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644963; x=1797249763; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rsjiQU5gRKGl0mpzMjiJ9Ibd9OMKPmTeE3OMcd7Xo70=;
        b=MWbZM7MTyuqkBRV/cHIHpFqfMkIIqAVRr24GvA9YCpiORfi3LpHLTZzJCqDA98gPKx
         6outoDd8jok5Gw1ZslMnB4eeUhrwJvmA317wzT5Ts+17Jp3AwH0M9MsUKRuJQlE3ldHH
         2YcSrL4ogkq3k6jBTUwRHKbtc5U0r51yRkMRQVQSv+sELQzED7mtdU++iezY//QIOY5A
         8EyiBySfPDM0UAqxhTKuEruVLGk/yo/M5YopWV/aswGnVr5HYTdgbHMEwn5wMPjMCCdi
         rc7CSL0D5mpZsfCGbUgX1u0Ex7KfmgLUEDatr7Epv5cUFZu/6OuLiK5/u6LcK98Ps8+Z
         phqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644963; x=1797249763;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rsjiQU5gRKGl0mpzMjiJ9Ibd9OMKPmTeE3OMcd7Xo70=;
        b=cC0Hrb1J0WP5BP5dXW6XU0veL3udP5EgquRdQOxMq1uI0+4GBeNwcvB/l9Aktmj2E6
         pczIo7+uvg/hUrcQdZ61CNrjfS3P2TI9fHIc85j3fWDHii1+x7JtHeCw9duf/MmuY4rA
         G2LxJ8tlvoyArwlDObvrgTol5QwicHbXzR2U3Rs6SUDAQfn4lf6xQ823RLkM5QrvJWor
         P2sHznCyRw7RQC5hK+8K0oOtpOFQl2f8MogrqaFYDvbr5Od5T8nyp9kUYbR/8d8Y2wSH
         Q2qHP/RxUdRoD9yEkLNuSBBhio3960VI++hNMHdsVMfd95XUPr4/a1seBh8Fc1exH/6c
         TY9A==
X-Gm-Message-State: AB4q+uEe9p0By8NRVZ7CDvVVVxnDFc9Vh8OodqtPuQccqCz1o8Pe6izA
	aiFQWVRtDluDKbX8Wt07QaoDd0LsBpDjlV0aHFyu8UWCTQtWFEQlclIfAoyfnlqq
X-Gm-Gg: AZFdTZc3pYYTB7seZvyiDR4Hj/4NVRZaJrKtNwTCFBIwJnsmBTZ2fQNDKg7QKEcA3Qp
	anmzJYPtKunoAW3pitUxOBoAv8H2Kux8EIHMZpL3ubyKlhboyhPsaaPdCaDjpCjkInZdjo+HEXv
	o0tgJhnVyhHM1kuEuhADM0kbHZX8NbixRAZyhDp77uKqZyQmx2sSgfK/olkGmoeSltsjn5KJ9tS
	qPRRKxIdvhrS1ceqEvszuggFl8VDoggojmbbBRXrpIZjWhz7NxBj9RpCdav94lgECKs05kXxPxq
	wW3NcVGTgsh0+vO68cMzbBfgJ/DAtnNGlS9fRxBvYUCIHExqdlWzZm39pa7rJerjfLLS9CA0agc
	uw5NTjfTc2qeSmz4YqPeHbkECzaMKIHriuhKl3bZEW8m93CneujxssD8Fn9ttwq03Pcs9npjbPE
	++qlb5o4moTEnO2BHlHwH2/dUc8emlGMJkj87sIx8suCrjtYAlqVoLCTvPuXcctw6D1m8IDi9iS
	XWUup/x5aKhPjv1vDAYsk8ty91JHPbzojPldlZDfBF6ZqaucIxAj+P0o5Vlxe/T343cJN2RDxae
	GRd74PKKqot9DeQyvNIxfNxOwDJ8ug/gag==
X-Received: by 2002:a05:6000:61e:b0:493:8847:841b with SMTP id ffacd0b85a97d-4d1e8db7bafmr18786447f8f.19.1796644962484;
        Mon, 07 Dec 2026 04:02:42 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dce37dc3aesm250637f8f.42.2026.12.07.04.02.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:02:41 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 26/30] dm: lvm: include xfuncs.h for xmemdup()
Date: Mon,  7 Dec 2026 15:02:01 +0300
Message-ID: <20261207120205.1383217-27-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
References: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_040244_748044_1A984B2D 
X-CRM114-Status: UNSURE (   8.77  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  lvm-fuzz.c calls xmemdup() but never includes <xfuncs.h>,
   so the prototype is not visible and the call is an implicit declaration: drivers/block/dm/lvm/lvm-fuzz.c:158:8:
    error: call to undeclared function 'xmemdup'; ISO C99 and later do not support
    implicit function declarations [-Wimplicit-function-declaration] 
 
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
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:42f listed in]
                             [list.dnswl.org]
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
	RCVD_IN_DNSWL_MED(-0.20)[198.137.202.133:from];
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
	ASN(0.00)[asn:7247, ipnet:198.137.202.0/24, country:US];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::42f:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: DC581202228
X-Rspamd-Server: mx1
X-Stat-Signature: ft7xztppkoc1n874cuop1ge89uti7z6f

lvm-fuzz.c calls xmemdup() but never includes <xfuncs.h>, so the
prototype is not visible and the call is an implicit declaration:

  drivers/block/dm/lvm/lvm-fuzz.c:158:8: error: call to undeclared
  function 'xmemdup'; ISO C99 and later do not support implicit function
  declarations [-Wimplicit-function-declaration]

The build then also fails to convert the assumed int result to the u8 *
destination. Add the missing include.

Fixes: 22c2baac6396 ("dm: lvm: Initial Logical Volume Management support")
Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/block/dm/lvm/lvm-fuzz.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/block/dm/lvm/lvm-fuzz.c b/drivers/block/dm/lvm/lvm-fuzz.c
index 3eaec8c14b..377fcd4b85 100644
--- a/drivers/block/dm/lvm/lvm-fuzz.c
+++ b/drivers/block/dm/lvm/lvm-fuzz.c
@@ -4,6 +4,7 @@
 #include <block.h>
 #include <fuzz.h>
 #include <lvm.h>
+#include <xfuncs.h>
 
 #include "lvm2.h"
 #include "lvm-md.h"
-- 
2.54.0



