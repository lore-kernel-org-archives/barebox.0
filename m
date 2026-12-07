Delivery-date: Mon, 07 Dec 2026 13:07:35 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaXVH-007I9n-0z
	for lore@lore.pengutronix.de;
	Mon, 07 Dec 2026 13:07:35 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 91A2E20285B
	for <lore@pengutronix.de>; Mon, 07 Dec 2026 13:07:34 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=EbWniI4w;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=FXNO0hgF;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 198.137.202.133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796645254;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=6at7Kr7Am1+KHTkesskXpmQkdNia6Q9PHx1XocmvoBM=;
	b=LqGd/gLFiKAC7pgXZTKOr/hcYJSP6S0Mw6uRmUTV0OcMndwT5cvMrByERdM1uk+cTCvaoE
	C/ghtHGLSMvqMwaRVC/ML+aMDSXKFXYHV2bmH/IrlVv2CjAoAkf3lhLTKXkxqRGW6pkw7W
	EN5WTcQNDjaitcDtA1BR21GBvE4dsAl4hLrT+SvnqmLSom1bGEfgwoLQSWsm0KXv8oAT2M
	70DDXjaJX/+iAgRV6LfBznVNidQuRAPrpd5GV2DsVf3NZEviNz5f9dLvG1GHzYEHU4JX1C
	NtbQX4n+rcFSmqCRM3NLa1hqk0gJ4R8c+OAOcrRseBD68eMtBPjjrwdddz32ng==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796645254; a=rsa-sha256;
	cv=none;
	b=Wz7JEJVnPD5aVykfn1caeMdXIbr532Ku4b/1yQphQlgjcIIqwiNvQg/TLDCOnILQV/pOqU
	TDpOLB5cWtUp523WzQkUxIopVWb1wLqmm3S6dTPmszL5RRxWhOMw0CXAh3zjOXA6EzM7Cl
	cN7gSBq8vOwnHfbXmlcoQ3i7ER3tAvWU5SxrO3wckvK7gw75evYLR1E9xZZ9y3vzX/mAm4
	aXI6bPowdI3XHKEd0l6ZTDYDyPatF6oH5DuYhXSMSjaO+87j+pJ6LYBEFGSw4QL7G+ny56
	r3/xKnxc9LMkKvxIbtg3fmyGnh0cNGnabLGfIe6o81iGqwzF3CdZGQIiDbSvsA==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=EbWniI4w;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=FXNO0hgF;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 198.137.202.133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6at7Kr7Am1+KHTkesskXpmQkdNia6Q9PHx1XocmvoBM=; b=EbWniI4wzr0XBj
	aUbLBSaEcPjMFLm2kafD2H8/8qQhNN6N0VUZPqyUdIRBZqVfpBW9KH9Ux6Qmy/cGUVDxtwB8iUulr
	Ddvzy1Cy7BhZZImnhl+AX45CBRTCX2BY082mFHFb7U1aXjAhq1/r87OwDVhhn/dWuSlzFCPPqIVEY
	3Tbf/MqAX6yelGYbTXb2YetU8//VRRe3QrS26H2G4i1ht5vC17GQTR5P44DrL5S/CO5w0oswGDgCc
	ICD7He125al7+c2cd7q+DU1W1ZqqoHF0CHekMKyJrvlwLrfc/qU94ZrzYxuRO3Yt8Zgk2CAVVw1v3
	0+fm6KXYMBbPDTQS1wYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQd-00000005VWl-0DpG;
	Mon, 07 Dec 2026 12:02:47 +0000
Received: from mail-wr1-f47.google.com ([209.85.221.47])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQZ-00000005VMp-3Xzc
	for barebox@lists.infradead.org;
	Mon, 07 Dec 2026 12:02:45 +0000
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48e09aa5264so2019639f8f.2
        for <barebox@lists.infradead.org>; Mon, 07 Dec 2026 04:02:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644960; x=1797249760; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6at7Kr7Am1+KHTkesskXpmQkdNia6Q9PHx1XocmvoBM=;
        b=FXNO0hgFic9C7RuxToD7osBHp+ii8priUDwnjspJjm0pD56q9hp6JjvFvaNH+ThAID
         GobirPiTAxW4PpWUEXTEsTaVdkNdU5wTtukIs++goVjQCWMnSfb/imemWCvM3Y6kxX2c
         rr5h54iCxTOp7lP+U4of+8SD4BygEs5aqsTVFaTf/lOhKy7EU8Vad2UWI77D0/fSAq86
         KgMxLGOxvi9ePxz/1DW43H4QWlLp8HhOlmMcYVEcF+ZcrzJvALgX1HTIrpcAyOuOhPFn
         8ywGYojRQ3WJdqiEBb3Wb3TrArcbysKlvv9KeAX5zBFP3inTJuEp5V/OApHhBDaoML4x
         VP+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644960; x=1797249760;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6at7Kr7Am1+KHTkesskXpmQkdNia6Q9PHx1XocmvoBM=;
        b=Dvwh0fl52ds411ziNKQ7JMKWZqJEid06fYypxsfSPYxph8BkscIf7CQKFe/2mb+BkV
         Y+hICGJsvIvrtwwgO53e8Riasm6FAxCbOFZ8CW5coRTp3dbcfm2J9L5qDqQPfuQs1qcW
         epIR6SxLwuAuJTdSPZEnYBCewMMXoxGB/v+fYhtRCWzqQ6TIKnSz4HgIdYo0aUay8n3W
         KfzzPw8O8xqMAE5CcoXbyZwOT4SlpThNeBLXxMEcK5EyBv20Wp3CoDk5BX0F0z4jHS0A
         C+/gI/MPj01t6QB2y3LmnFu4faebkpaFr/YjzkAhfHwwZf0gssvtAdgQvbYnmS1FVBpa
         V72w==
X-Gm-Message-State: AB4q+uGshUF08HicPeSt91stWGXnHxxUP71rS/JFw0vtqy7zONMPZWjP
	3KavhT0h1WWH+jQaU/zv4k1j9J1Y29IJoMgjbgE6odmy8z7INJ1di5ehz/3NVY9M
X-Gm-Gg: AZFdTZdH4KZLCNseKc9BmMNJOYytx2XZq+e6DSI3fM0I+okHEL6afNLXUzr1J6FSzGq
	nHCAKmYzy2qv/xw+YuDg9o9zwj88k2jrNHba/SnPuzc3qTKBb6upDNaz+Zi4IM9oFZoyP/+vpJv
	xOSgL/t/eEvySiejTG1GgEfx6PzcJ4ShYVIgcg4siZN46WrO/bUuoCnhFRY42OXua08KfcOUUMu
	oTGd0AfITy9ASDqD2d2H55n/QJ+OBlAgnc5fPvVcquGdZ7RpH3TGohw336Yi3WdBnYlbplw3SIR
	WSL/q3P90JWGX3pelJd/62YAfF3q4Pk3lCsP9IZwgS1M+x/JAO962xXAqHVh3x4XLwZifGrd3Hl
	wd4eB0TCoE3gImVICY7i4xizuWg0DPXFoYF2uxsv092wjJm4duTP/bZeBwwH2OCcxzcWTm8XmPO
	56QECthYzr0DYfFF7mG8MImi7cfmNsACn6TQyiM4vIVKGnbrHKmTW3PjmGsuPD2Z91PKF5xDPZ8
	dj3U30DxsRO7r7kuzsFSERAJ3Qzjwh1Imq6GY8vQbNVsZo8GyWIvikjL9ZNlQaYFGzzK4J5E2TV
	rQbhVemfPgEDZVv5XkJAFSr7Q7RB8KhqRQ==
X-Received: by 2002:a05:6000:22c6:b0:4ac:4592:19ab with SMTP id ffacd0b85a97d-4d1e9b20852mr21262252f8f.18.1796644960153;
        Mon, 07 Dec 2026 04:02:40 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dce37dc3aesm250637f8f.42.2026.12.07.04.02.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:02:39 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 24/30] dm: lvm: avoid a label at the end of a compound statement
Date: Mon,  7 Dec 2026 15:01:59 +0300
Message-ID: <20261207120205.1383217-25-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
References: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_040243_908148_63D6B5E8 
X-CRM114-Status: GOOD (  12.99  )
X-Spam-Score: -1.8 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  lvm_vg_iter_new() jumps to a label that sits right before
   the closing brace of the for_each_cdev() body: drivers/block/dm/lvm/lvm-core.c:671:2:
    error: label at end of compound statement is a C23 extension [-Werror,-Wc23-extensions]
    
 
 Content analysis details:   (-1.8 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [209.85.221.47 listed in list.dnswl.org]
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
  0.0 RCVD_IN_MSPIKE_H2      RBL: Average reputation (+2)
                             [209.85.221.47 listed in wl.mailspike.net]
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
	RCVD_IN_DNSWL_NONE(0.00)[209.85.221.47:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: 91A2E20285B
X-Rspamd-Server: mx1
X-Stat-Signature: cb9iuwoj1zqbp5t8f9wwecmi74napxqg

lvm_vg_iter_new() jumps to a label that sits right before the closing
brace of the for_each_cdev() body:

  drivers/block/dm/lvm/lvm-core.c:671:2: error: label at end of compound
  statement is a C23 extension [-Werror,-Wc23-extensions]

C23 allows a label to precede the closing brace, C17 does not, and
barebox builds with -Werror so the warning breaks the build with clang.

Replace the goto with a flag: the inner loop breaks out when it found
the entry and the outer body continues in that case. No functional
change.

Fixes: 22c2baac6396 ("dm: lvm: Initial Logical Volume Management support")
Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/block/dm/lvm/lvm-core.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/block/dm/lvm/lvm-core.c b/drivers/block/dm/lvm/lvm-core.c
index befa534815..092a5dfed3 100644
--- a/drivers/block/dm/lvm/lvm-core.c
+++ b/drivers/block/dm/lvm/lvm-core.c
@@ -634,6 +634,7 @@ struct lvm_vg_iter *lvm_vg_iter_new(void)
 	struct cdev *cdev;
 	struct lvm_pv *pv;
 	struct lvm_vg *vg;
+	int found;
 	int err, i;
 
 	iter = xzalloc(sizeof(*iter));
@@ -650,6 +651,7 @@ struct lvm_vg_iter *lvm_vg_iter_new(void)
 		if (err)
 			continue;
 
+		found = 0;
 		for (i = 0; i < iter->num; i++) {
 			/* Use the most recently updated VG metadata
 			 * when multiple versions are available.
@@ -662,12 +664,15 @@ struct lvm_vg_iter *lvm_vg_iter_new(void)
 				iter->vgs[i] = vg;
 			}
 
-			goto next;
+			found = 1;
+			break;
 		}
 
+		if (found)
+			continue;
+
 		iter->vgs = xrealloc(iter->vgs, (iter->num + 1) * sizeof(*iter->vgs));
 		iter->vgs[iter->num++] = vg;
-next:
 	}
 
 	return iter;
-- 
2.54.0



