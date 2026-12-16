Delivery-date: Wed, 16 Dec 2026 10:14:41 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdl5t-002Vhc-1I
	for lore@lore.pengutronix.de;
	Wed, 16 Dec 2026 10:14:41 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id D747A20210F
	for <lore@pengutronix.de>; Wed, 16 Dec 2026 10:14:40 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=CmbUn020;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=hGyFRuu5;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797412481;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=Lkebutq1TdK6g91w7ePuBsVLjh00UrWU8khCSqlutHI=;
	b=Sck9HG2VP7NE2UpKBlCRKXhCceB67G7Q+hsst4M+5Kek0kBugeL78TWCVgR1UMnGlCxShV
	lAog3R0KOaEnsGJEkpJ7j3lbO33a1DZn6fWcmIIOFiCGKtbnlzA2yK0JmTuztcXjkuxunB
	M32JWQZABXyjwqLFFEBowk2+hxOKQl5GCi7lw/SqH0HRtQl4yY63VGuC8w3l+3RS3J4o8l
	1p8Zi3Ybt1a7jzinY8QzUdGlCkeAI8XV2HAg9ZfXs2QGWG+3eQHyAu76BJeBi0q0Lp3ilw
	aSHG4LHOHLrg4oP6ljC1V/KvXqF1y/QoSObE8188uR7RuJ6NC6sRv0UsOZ7aeQ==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=CmbUn020;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=hGyFRuu5;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797412481; a=rsa-sha256;
	cv=none;
	b=FWaWgUjskRyCCDttwqqMzUADc6a63m60pMhFHhgO59pArzUJ+3FfZWDx3lxcfqhh21LIIA
	MQshklgRdz8sSRUx1U/mix86aK4Gbdku2s1hqEdX9dy5SZuxplwFJvor6s+15j6Im06p4Q
	50U1+RKBoW8VUNWnEZPnn5hsvP7yaHyJp7zlD3/iykpKDQveeiX9B3gJSD5Ry5LBlAwk0q
	eTVSDBnNdMwq6Hcjlm6uJErI4UHaX21jTjRBH8StbnjAN22Ql7ZQgUgmj8hyuREh6BYtXc
	oXEWAJwRz5yspPlgKXWFfgqxBF6Hr5mGaRbBkYAkvI4hjOVxfsyEyOYzibLcsw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Lkebutq1TdK6g91w7ePuBsVLjh00UrWU8khCSqlutHI=; b=CmbUn020cW/Xaa
	UNkJjhmHR4TtkmKrEP3D1CuBHjgyfYCcGSkM3bbpdbeG6VZhE31+L3/TaStfX+CiWw8na1m9IKxFQ
	KYoeEXDEjKY/HaeWMcqivN4To81qejA+3QR/exfF8ber22xGkWe12F3LTW9ZYYCO5ZWUJbOQI1WU+
	C3+nLaJisXRUv1CIe0/bYNu8QhUgxFSbIIBoz2AjyZI529gjvc1lsCxi9neYdVTM2i/3pX5b2hTOP
	MacpF3lSKBTi5g9di9PaaEtbEksRX/Nf9Bci7jy6coIJxoAp2WgcYW4/dmH5Ll6i2Nafuv8YvEozW
	54gj2lghg8HYKnsx7P/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdl4w-0000000D5tA-0x2l;
	Wed, 16 Dec 2026 09:13:42 +0000
Received: from mail-lj1-x22f.google.com ([2a00:1450:4864:20::22f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdl4t-0000000D5q1-0Tse
	for barebox@lists.infradead.org;
	Wed, 16 Dec 2026 09:13:40 +0000
Received: by mail-lj1-x22f.google.com with SMTP id 38308e7fff4ca-3b0081e51c5so16435391fa.0
        for <barebox@lists.infradead.org>; Wed, 16 Dec 2026 01:13:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797412417; x=1798017217; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lkebutq1TdK6g91w7ePuBsVLjh00UrWU8khCSqlutHI=;
        b=hGyFRuu5WGukDCIvHgdYek7Luha5zKjGOvSKlBPzbsSzch9w8Gz6Rb8x33wN5gDtw8
         zBLLn9TwhTVTXOLTBn1PWNY89qlEYfoRNdvi2pru0c4Xg9HuJuiVX5dO5Yj5VkApVo96
         IBAKKoXY9Vb6uheVwHQnUa1Z1FzoVJF9tqhY1Vt78MosHQRqUpRc9VYl5udqQv+pjpi4
         J1GUHujo3Zy3pRsLgcI2LcuUHoZigpb+EXpQt4yiz8n4/LTulCs0R7zdhDAcNZyjRUGh
         u4BR3lIkgwccCh3jhiLXzKCPcEjf0uCfPAzbne6JmxpORAGhF4S+Ta5g9uZxUdT/cQT2
         lnEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797412417; x=1798017217;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lkebutq1TdK6g91w7ePuBsVLjh00UrWU8khCSqlutHI=;
        b=eBKJD5Wz3lVzLO3zgrXfT+lhYHCxSindXJl75IaG7yKtVkWXX/teNkCQ325Cop41cS
         PIxzOtYab9CsM4yJ6xZCDOG0Juh04SFUsV1a6dj3BWlWOFufFZDwITsjYo5PR6nhSck1
         aZAdn9H+DCqS3CnfXnuzV/xfDs+sjv0hxWky/qL3zPq9q2ZzeizGeiVLa2Wg6B2aJ4tz
         z06yaRh81iyJ1/qEHjcBPMbI3za7EV/nM2F/4figId0nffU8z+n/SmkZ2Tq2ZbZ5TWLq
         yQ0yij+SK7E7P5EBGVVMQ8Vq9AuZapwQyUPULYTyW18rBMU2XBd7NO8oRqdLR1ef+omn
         GEwQ==
X-Gm-Message-State: AB4q+uGkkrG7B98T8ZIuYdsio8aq+9//l+1a+a/5jISPHyVtPIG0w5ZF
	mvyEHbG88AY+Y5f4OfIEP+KUdkfpu1d7kqHX43A2M3oPSrn0q88vAQ9SbtcTcQL8
X-Gm-Gg: AZFdTZdfSH9Vl2oEyPI3JIqMwVoH3G9RQzwyDEeGpeDW2tWf22/PpnI3/ZVpwf6vWTK
	BSLjbqko4djx2EQ6UEp0UpakpK64FCEkaYUc458IeKDg8lQ+g0wNgPALuxcvGTEkNf7JSLQsFD3
	We9xzcFPKW4kwEaQ2f13p5eIJQ3K6jf7ucYxI+z4Teqc2l3lp8wPlShKD0JxY7siolBYEeeDawo
	35RfMfZdg2knes+2n6tnFK64einWyLtFvLerEQutncfA1xWRTlx8nO/Q1tydWKgp+jSAFFEwQ1B
	QLJcnpmC+nSCKyiF0T2lzqNphSTzs3k1s0ynM6kK4JbqPOYoADsjr+AmmFWiacRcpcR4WgM+SqV
	MBXQ5Rhxx7vxw5pd59+HzZZDFEoc/R8QlMejAMCWibAZHvEL5f3lsZ6gRfYtMGKRGZl5MhVPuDZ
	IVrZkcyghiKVeubo3qG7gSTFJyiY6ce5vRR732SO3pT3CFu4MJ9vWA2pnJ+snlolm2XkukE7oBB
	84s7iTYl/HUmfMmYdA44Hh7b0GSANHzEO6mJF0fAsqUygVmjeN7a4qQZ/Lf2gv3pqeJuWOAjdvI
	FpdjNWAREJvJe7ziS2suauw2xaYRPvTbTJesovFeSa+zDZ4rjLsoI4ZQ6xpFmjee9ax2stT7EUK
	JL6KJXOMeBLvYH40=
X-Received: by 2002:a05:651c:902:b0:3b0:22b1:5f5f with SMTP id 38308e7fff4ca-3ba0537c66bmr4934191fa.2.1797412416935;
        Wed, 16 Dec 2026 01:13:36 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de993972sm5097521fa.26.2026.12.16.01.13.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:13:36 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 4/4] tee: optee: add the missing SPDX identifiers
Date: Wed, 16 Dec 2026 12:13:18 +0300
Message-ID: <20261216091318.3844392-5-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216091318.3844392-1-eagle.alexander923@gmail.com>
References: <20261216091318.3844392-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_011339_158259_EC108470 
X-CRM114-Status: GOOD (  10.00  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  drivers/tee/optee/avb.c and include/tee/avb.h were added without
    a license tag, unlike the other files of the same series. The code is derived
    from common/avb_verify.c in U-Boot, which is GPL-2.0+, bu [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:22f listed in]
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
X-Rspamd-Queue-Id: D747A20210F
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::22f:received];
	ARC_NA(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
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
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Stat-Signature: tfpnm49paxstz8fc5fwo4mqrts4azue5

drivers/tee/optee/avb.c and include/tee/avb.h were added without a
license tag, unlike the other files of the same series. The code is
derived from common/avb_verify.c in U-Boot, which is GPL-2.0+, but this
driver is GPL-2.0-only like the rest of the RPMB/AVB work.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/tee/optee/avb.c | 1 +
 include/tee/avb.h       | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/drivers/tee/optee/avb.c b/drivers/tee/optee/avb.c
index 0adbee6258..3eedefba0d 100644
--- a/drivers/tee/optee/avb.c
+++ b/drivers/tee/optee/avb.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 #include <linux/types.h>
 #include <tee/avb.h>
 #include <linux/tee_drv.h>
diff --git a/include/tee/avb.h b/include/tee/avb.h
index 3873b5c59b..583efb328c 100644
--- a/include/tee/avb.h
+++ b/include/tee/avb.h
@@ -1,3 +1,5 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+
 #ifndef TEE_AVB_H
 #define TEE_AVB_H
 
-- 
2.56.1



