Delivery-date: Fri, 11 Dec 2026 16:14:14 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xc2K6-000uCn-02
	for lore@lore.pengutronix.de;
	Fri, 11 Dec 2026 16:14:14 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 5D7842006B6
	for <lore@pengutronix.de>; Fri, 11 Dec 2026 16:14:09 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="40XldF/t";
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MkQYv+cx;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797002049;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=mIlv4lXZZWJFKmQA5CJsnEuHNC0KjSi7ZL4vl1nLGTw=;
	b=EQlz4mao6xuVgLw7gZwEQ3iw1TZWY66xZ44nOFGRhQwEVrsnxSXmhz70MuAWaszfZOaofH
	DrpD+cK/2Vkk0kSuoevdC0tZtpNWzhSPCPEo0cOz70WTxKSGf1IyBNgcvYfYZ8GGzX4OM/
	2zTY7Mn0SgEIqYEPAG96om1dJuf/qT7k93wfydCxBOfQLeBwk6IFoqZZFwCAVDHWZ7exU2
	TSv3bnMH/O5sdYYaon6RFVgAwqTlWu/PnKhIbC7E/KN6M4a/TO3z2gR5a1aJl6yjxfxTkK
	SohrcJghe3O0QCKqtgDUa5ft3xhzZGyZ0RE1CTh9grf9Fd1d+nVfBboADdRuIw==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="40XldF/t";
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MkQYv+cx;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797002049; a=rsa-sha256;
	cv=none;
	b=AYSnVoSo79jxoQHwv+qNrVmOXumFtDKPUFemJbZGLjx6V/7XcUQNSpqHB8gHZ2kdPb4S9v
	/d+Q8Sp/qEvD+AFJ7VNSEa5/Uc1xtvox5NWMcZ7IhVuaoRxP2VY7R+V1WmQodvkGEapAIb
	+51ZQgaPyhNg37npmJwvjh6iwhsbjZtYHEF+nFi0Ws19ysw6oY/auvqmPDedPrw7G5CzfY
	StikeJc5fFa34H4awTn7HwUIZIHcvR8zGp7VkxsNpeqgy/5eJodUUTcjdexNZ073wt3hG7
	jV/rScE7PB6cKnGkMj0LrKMlMGz8cw1/mVB6WoUWja5fPV3e+jJVjetIvxypEg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mIlv4lXZZWJFKmQA5CJsnEuHNC0KjSi7ZL4vl1nLGTw=; b=40XldF/t2V45gb
	PBubLvGc2hWN2PqEsJkzMjimc41lA/1TZcES3UYncPuX1zatKtE0fJ5TtbQWYmZKHtOvsRG1tjS7X
	vnKqwRCjbC8DVU3cRdaT++XrSjRTCSuvoSoO8V7hjTyO9EFvlMO71+Ypdb1AodBr16r4n9stVOhqI
	jXgK8W1av4dAxv/Lrqr1U548MhFMLRkgFSra+AFi9y8EaDaD3b5LW4cQjHqfoJ4xe3puDf39l1Xo6
	z+QbNn6iSOuI5lMIPuUC0YQkYYRhL+kkA36j6suiwU+LKly9RMnxIzELWc50azSgIWmr86r3PK1rB
	KdHGWZ+LFc1NQdnEPUVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2Ip-000000017Tm-2nsI;
	Fri, 11 Dec 2026 15:12:55 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2In-000000017SH-0hFs
	for barebox@lists.infradead.org;
	Fri, 11 Dec 2026 15:12:54 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso8728375e9.0
        for <barebox@lists.infradead.org>; Fri, 11 Dec 2026 07:12:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797001971; x=1797606771; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mIlv4lXZZWJFKmQA5CJsnEuHNC0KjSi7ZL4vl1nLGTw=;
        b=MkQYv+cxNgWL0no0njy2jXEncMLybzOS4H/wawPJAbmGC09DFhBOs/sHpxlXBCV2Xe
         lPT7/xBLEoVoAV838TKSoX4sB7hPYdEN3L8RQR8RRmKMHNFowTbVa+3Vag5VlYbPV2BD
         s86bXMrwypji8JOk60Bpbu5rySTQ676xDKGTrD2c1UI4dBaI0ugE3TaQfOgx5eEgwCUC
         5aPu2Wzrag1CbstETiXZmjY3mfmeXBlVVrYYhvB/STT3AqwRimq0BoI1uC/va3EGF7t8
         x6hz/mB5Cr4VhszGVcOpiSAuqSW3J3qjTRCUNH8dciqsb0LaVcaPaSK9MygJKWV2tmfm
         WTPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001971; x=1797606771;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mIlv4lXZZWJFKmQA5CJsnEuHNC0KjSi7ZL4vl1nLGTw=;
        b=dVG1LjcuBgF1dRrRsoBz5mC80q5HmCQwSvs56/3DYs09Hqvrvo6fkHgy7OFjFOIpsr
         6UCrsqlZ7OpjEzy2ccHXySiLfAE6dM+T/+fYitmqpyhy5Nu6xiNaUx6aVKY43Gp0KBdT
         3LUIx8+TzB3HmQiZCCgrekQ2WaYYdBNn0Ctfymu5uxH8vJfIuVbyDy9EtQzhrFWMB4uU
         7XMNhGflo6FhQwRglR56wB/rJIRwXN1TwkSHwkd9d5dtOscJA5rQQNjBsdpABq1w7X7a
         3NH1D2i03sO+hC6HT8EtrwCrc+hFYfXlmKZyKD22uv57m9Jker0G7owMzWn5zBcbi+VG
         kDZA==
X-Gm-Message-State: APuU4Z/50VBrKArcuWqdskU7ruq2EUrbc2w3QcR1HRMPz/OVh+LTsGoL
	Barztp7pqb+L2uDx5n0tyVsDxCir61kX5vj+mCEOyCD/cdpFGbFPXgAKGRmZLg==
X-Gm-Gg: AZFdTZcXuLJowGBDCIAt7F6BrCMPpF882pO0UMncqge39NDjpyzXm3JkGvR9bVRCpFF
	Rd1V6z14nUK3NFVt1nAEQ8hb4Bt63LEnSEEFIG2jYDOBoebhrAOIoBHbdtjWCliAZdz6LChzzpG
	Ug40GkOoYFjt4dXUF3wO3xjhOtAQb1Z0qEwkMrD9Fe+RrYA0JEa3vQfZFQH1XHxi6OF5w1OweFG
	8YgkNad7cz/tPS5WCHzxrAvIvbEgatz/4D5uhgfwUHublej2lJvT0r0gmXwkNhNVP5dk/sR8kCC
	DqlJ+tJyVObP1o6cncpL7U0G6rMnC8ASS9FsJiBd4AB/cyRIsbTjS+61ZSEXcy5cL1NINntKl09
	XqU+YCuVH0fkE21NaFHUuY7El9rjGRsrdwCcylLJ/UlqUHkblDW3mcSz/cA17g+tyhv181Sg3bQ
	9K5AlP2dbcVoh+UFJx+decp4H6pANlACucfLZ+RQ78knavL8AaI6y9HMIgnKDTQfosxyMaieN4o
	SF3M+PV1kiGNXVUjU6ML4TvTjFSor+E5+7P35IBuNwrrRnJe0YCITEvRKfcy5SkG99WBoqmAikV
	kVswqQZbqBdiEKopDsMQy0Ic9yLmr9naL8EAKLxCgejfCyOPh10ZWs0=
X-Received: by 2002:a05:600c:c4a4:b0:4bb:6c71:b269 with SMTP id 5b1f17b1804b1-4bc27bdc454mr55552715e9.28.1797001971149;
        Fri, 11 Dec 2026 07:12:51 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3f7dc4089sm2939100f8f.42.2026.12.11.07.12.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:12:50 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 2/2] w1: gpio: allow COMPILE_TEST
Date: Fri, 11 Dec 2026 18:12:34 +0300
Message-ID: <20261211151234.2819178-2-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211151234.2819178-1-eagle.alexander923@gmail.com>
References: <20261211151234.2819178-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_071253_216398_6688D7A2 
X-CRM114-Status: GOOD (  10.54  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The driver uses the GPIO API only and has no architecture
   dependency, so it can be built for compile testing. Checked by building sandbox
    with COMPILE_TEST and the driver enabled: the image links and w1-gpio.o is
    compiled. 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 SPF_PASS               SPF: sender matches SPF record
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:32d listed in]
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
X-Rspamd-Queue-Id: 5D7842006B6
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::32d:received];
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
X-Stat-Signature: nf7a68nrueaifmizp3it9wjxgcromebd

The driver uses the GPIO API only and has no architecture dependency, so
it can be built for compile testing.

Checked by building sandbox with COMPILE_TEST and the driver enabled: the
image links and w1-gpio.o is compiled.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/w1/masters/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/w1/masters/Kconfig b/drivers/w1/masters/Kconfig
index 1f43bfab5b..1acf6a1348 100644
--- a/drivers/w1/masters/Kconfig
+++ b/drivers/w1/masters/Kconfig
@@ -7,7 +7,7 @@ menu "1-wire Bus Masters"
 
 config W1_MASTER_GPIO
 	bool "GPIO 1-wire busmaster"
-	depends on GENERIC_GPIO
+	depends on GENERIC_GPIO || COMPILE_TEST
 	help
 	  Say Y here if you want to communicate with your 1-wire devices using
 	  GPIO pins. This driver uses the GPIO API to control the wire.
-- 
2.56.1



