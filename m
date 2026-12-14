Delivery-date: Mon, 14 Dec 2026 15:17:12 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xd6rY-001ufU-0B
	for lore@lore.pengutronix.de;
	Mon, 14 Dec 2026 15:17:12 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 87E7B2021DB
	for <lore@pengutronix.de>; Mon, 14 Dec 2026 15:17:11 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=X4YWrOqD;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=BAj9CB4t;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797257831;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=2u+HaVqRx6O9FCK2OV9EE6anjTps59sdyNJWRKzuKbc=;
	b=KFPPPh9G+LKR5afql0KdJ6HT0VCzLVwmL69UMynA0xtix8SFLdxAMj+n9cuMisUkUvy4u1
	F03QGbErXWyRKMKvK1FjfZ7va9JS4kDSkZ/O1Uy7wjMx0ri+IA50Ub2F2ld9IESR5oEOeG
	yRPwy72OWDRUdjmsPrUxHSFHdqEussqZBojURg+9wEwHY1LkkYIMr4M4q86xEjw1ek1L65
	/BlNBe4f24wA8C8A43+UPtaWKAa6O9gGZcF3TcJeGrkyj9KobjDO2asT1yZLMkjllEJr64
	wQ0VPfUTBeJ9eZIyIs8LgITphNTW03xaUDNuAPsMLj5/8Zr74iBWULfEmBbqyg==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=X4YWrOqD;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=BAj9CB4t;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797257831; a=rsa-sha256;
	cv=none;
	b=Yx9UnPBCDiF9GJZeh9f2PGdzentmfeby0fuGg7jY54qfORBACf2js6vfylNOjMl34Pyaz1
	r9StgNzFEj1ZC8HJWJvZ4o0pOX4aXKp4M3Hw8EDYXSgCEVsJcyxPtMgTRxpZEfAyt0SFQP
	M53ZD4Cu+lS6oaQDJe/HdXQE0MHEQy4iX19QyL3gnndTD5paSElnGPRrGnj9H/QAWU8faJ
	9sY/JqLA8f8TyZjgMFUSTX0lbOzNmfWqsqxptRerLvg199GnusBeLPmymL58YsAGRryDEz
	sU2MJYnxsDaruoyfcWodVx04W6ir70nT3FY81QDoxZy2tJVndSsZ1zQMlc8svw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2u+HaVqRx6O9FCK2OV9EE6anjTps59sdyNJWRKzuKbc=; b=X4YWrOqD2hSY51
	f6X0vZQyqsQoPuUS0YM7noJWqii1HrOHcrI30CZsKON4ZdlRDPny7GzUyGBThGmgmYj9YqepjNgV4
	en++0TSxDnqfJhbfbzLpyzONRABguQ43BdSouv8UWi754UvyIxANzVrEc7fSf87RiDqGOscztXzsJ
	i5UYqcvzOxpzpYXkZ5crTzhGoKnBVU6AzUQ6M/Dir8QjPB43DfrIHiJfk7QXkgUY4h0lLnui5zzH6
	JJzncg51oK6vBqt3SxePKCt1dBT5o3lxquEePC/YM8eZHOmMijtZLv2RDE4Q7AP3myXF7uktuwtMX
	F7b2vyS4BdMbaLvmEQEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6qY-00000007nP1-0qIO;
	Mon, 14 Dec 2026 14:16:10 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6qV-00000007nM5-2a8i
	for barebox@lists.infradead.org;
	Mon, 14 Dec 2026 14:16:09 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bd829e7984so8081325e9.0
        for <barebox@lists.infradead.org>; Mon, 14 Dec 2026 06:16:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797257766; x=1797862566; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2u+HaVqRx6O9FCK2OV9EE6anjTps59sdyNJWRKzuKbc=;
        b=BAj9CB4tVXPh1F5TenGkvFGaqHubX+6JFgTurBAyXuwDCsDacBGWgIwUCtTUwwzOjc
         q8v4zY3Jw/nVKYFjYzFeQL294Cf9inuPObChR90DmcYaV8y9tKDe1HeLDWE9dZgiAeEU
         IefMV8jgOvANlK6sJACjlqXjPbCueCzNpWXQPF1Jvro4zkfzPCaOwOul3yKW+ErvDd5c
         puQouUW70hCg3ByLGsBR8FHiERDBgKtLO+UJciKkAvRT6emxfHy5cRTP2uLQ8dskAroZ
         H1s94gpwIX/Gekl5mA65K+MMHPyfJavyFA4RbkQQNtQQC2kuKPklettyjvQBXfMag5ij
         TsUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257766; x=1797862566;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2u+HaVqRx6O9FCK2OV9EE6anjTps59sdyNJWRKzuKbc=;
        b=hRw6HZmWXvKKhK3Fjk9vnxMwq3ZKoQyhKG0KHUgEM9gNtaZ1rjfU2y/6oy3kg3ewpk
         Tfxi7ikulMLsBXnhydLv2aqIWIWSCyRStWGS50g1skFY9jd4PDVmfSLoNG/2/xCldBj3
         zv7c9Q2ce+HyCsAWQNpHGR8YVM8YaTX0YffDWTBvaOUMRkjWQB/kwpVubdYMax4ZKpp2
         +lg78C0tDVquiqR6Ivhw+kI8Ypr9a/OZHwhjptvD5SM1r1eRgrhxxJ0SxGmh7PcoBWaf
         YKFsiXHQuGTyv0K2CeiPcEbeP2hiqRtbTrdIMCXYxaR3s2l2jB8OBgK7y8nsgNa9kMPD
         /gfg==
X-Gm-Message-State: APuU4Z+dNilqOLmd/uY4jWk38WHRtklnE6iU56LHr48mV5nHgRLc/G1j
	Gs66tIUiUopnCNeYJG1Tn/mrNpJt4IK9xBblBk4yCaaI/QdvhvXLKNtTgIgLLGvtfpc=
X-Gm-Gg: AZFdTZffG0hx+Yh4RWf0ORFywmmNYa5+SDPERPOb8B0dAS+SD72MvylwdzD4UQi1oA4
	vcmrOXpfs+mHZCi/7Lb9fVkwJ47WIWADIL2MMSc5KNV7BCQ6NHHPWmoM+LD+Jg/A3ULBlZiXK86
	dMjrjNM7uYqfFkZc/wxKPjHUPJiMu3qOHmvStHSRohCBkTekU57f8sSyz3vDrsPZo4GE6ex3xOq
	g5+G7EZoG+xgZMLMLHm4IfTTLql4oj3/cd447eggtws6eX6Gu4K6hNp6tMQB4MrWaHF/uHwllfg
	i9yy5wQDu6bvxrDj8kKvVth1VMWM/J5ug8N4BPi29ffrGYWgpEwHzIlCtFmB6fEiJeMQxV1XQUi
	kWEywEg2hXettdBojOvMWoGtWfdu2ehlpk+MxB6yBIFc0jXOXXedwrAFM/zuBMv9XsVfo7XHq4h
	Ee8K+GLrsvPgpI/phpQzgsgJarrMnSPzSoDvhPAqZbrIaW1wJKRxxrl3I10cLwkTXJNj/nhmict
	m/dijghSjWr1hN5oQGPXsAypI943opjas+RAWbDCySWpKROt/Ey3p486kTN7foovQ6g2wsPm2Qh
	GoY/gILmrwuD/O/TjCnWQ4vJVwxqJtNz0c/tA7q0T5rCCrNNjYpSizDJl7qrs31mi0ObtA==
X-Received: by 2002:a05:600c:1c07:b0:4a2:59:f568 with SMTP id 5b1f17b1804b1-4bc34d236e3mr136039935e9.14.1797257765662;
        Mon, 14 Dec 2026 06:16:05 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm1527025e9.8.2026.12.14.06.16.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:16:05 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 2/8] nvme: make the queue depth constant
Date: Mon, 14 Dec 2026 17:15:52 +0300
Message-ID: <20261214141558.395767-3-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214141558.395767-1-eagle.alexander923@gmail.com>
References: <20261214141558.395767-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_061607_659316_1EFEED0A 
X-CRM114-Status: GOOD (  11.40  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  io_queue_depth is only ever read: the value is used as the
    upper bound when clamping the hardware queue size. In Linux it is a module
    parameter, but there is no way to set it in barebox, so it is a pl [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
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
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:332 listed in]
                             [list.dnswl.org]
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
X-Rspamd-Queue-Id: 87E7B2021DB
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::332:received];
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
X-Stat-Signature: spfnw11rzb5qw69zwyuuicdwgpdwact8

io_queue_depth is only ever read: the value is used as the upper bound
when clamping the hardware queue size. In Linux it is a module
parameter, but there is no way to set it in barebox, so it is a plain
constant here.

Mark it const, which also moves it out of .data.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/nvme/host/pci.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index ea582feb14..069e30fc98 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -15,7 +15,7 @@
 
 #define NVME_MAX_KB_SZ	4096
 
-static int io_queue_depth = 2;
+static const int io_queue_depth = 2;
 
 struct nvme_dev;
 
-- 
2.56.1



