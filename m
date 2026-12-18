Delivery-date: Fri, 18 Dec 2026 15:39:59 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeZ7n-003Gfc-0D
	for lore@lore.pengutronix.de;
	Fri, 18 Dec 2026 15:39:59 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 84AC6205A6F
	for <lore@pengutronix.de>; Fri, 18 Dec 2026 15:39:54 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=Tt0dViZT;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="YbpkuRX/";
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797604794; a=rsa-sha256;
	cv=none;
	b=YVjaWRS1aZCfAADRpNSFswQsxFWT3JmRleKGkYw8vbTxepXqgtsfGOjpCuVua1YoV8tXrP
	pQ41bBqt5RDEilThdcZQRPfitq7xZIUPZxao41vrSDg/EOYtbtAfAIyD/xvgyPOewaQe5W
	1/n8X8klx7OruYDkdntdhxy0GbpOMc4TzruBI1D8C/T3Mik4THCOZSG1bvWJPE0lWo7KX3
	YKcuQYSevVUh1Z5LRNAV37ZNQ1iTed0BQysh6efDuCE4wspyrkt8VWpvj1FcyK+OmNpzTP
	V6eIgQpXeip4gHQhDYldJhgFd/qV5nRVEVd/MyRR83Cpy/rJBNvx5KKd0ZJMEQ==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=Tt0dViZT;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="YbpkuRX/";
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797604794;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=fcrLu6+hUy1Zv64vqIxBbT+67yTDDZuGhoze2phTN4Q=;
	b=OmxPS36iX1UIyWNDNGqQ6N7eo9gR3sxDZ4L4JjpIz989pu87eq4rfKn6nh6WDMHNLDwoWS
	1APnzNzSX44PwKCyQ0uE5YNLjVl5TyYViMNQ0VanZxqlCh+2J/siAXBjOnzh2/fQA74a4J
	MbshFrqiTSBYjV9q5SeuPs883KxQIjyLf1sEftnB2CUKt5lS9T4N7iDYfBSd5qYxg3wTPl
	VGwwOXwVpTinYCEF2+7ub47YeOUQwoFkiURyrCHjUXA5DTyp808kO7Qo916wTotK6Kk/du
	T81YfTrGSHBn6pzWx1UrlJO2TWxcuzkWkZX5QJTsAXZKk45KZSFrhfXi8xUWmg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fcrLu6+hUy1Zv64vqIxBbT+67yTDDZuGhoze2phTN4Q=; b=Tt0dViZTKULNgL
	5M+5z/9Nbl6dQGjTAdFAJyUbW8gp6kefVCoOhgF7Cab6XrqKZhThuVrJ2Rxlw4Pohw7Wtxm+UeKaf
	YL94+ZAJixUsgguYr6tq2e2gY8mx2cA87/P6rzJt9ZxeT78RenTdugseYeJu2Jpor3sIwjtzK60wB
	HORifznyzOjlU1M6T65kOMvtWD5pg8ds4VZLTW0BdkSWxYW58q8imN830x8c6a1/CgkgUDnAOJtdm
	Qu0KvwaiejjUCBqlaVqXh/iatVVBKasBbNU0PEG06bHMyq69LvSRLQhccz0i4tnQTVZvi7w5TdmIb
	42yrD7aOawik32yU6lMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZ6e-00000002nQD-3V9G;
	Fri, 18 Dec 2026 14:38:48 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZ6Z-00000002nHU-1QjB
	for barebox@lists.infradead.org;
	Fri, 18 Dec 2026 14:38:46 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so14896425e9.3
        for <barebox@lists.infradead.org>; Fri, 18 Dec 2026 06:38:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797604721; x=1798209521; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fcrLu6+hUy1Zv64vqIxBbT+67yTDDZuGhoze2phTN4Q=;
        b=YbpkuRX/cfypAIKH7akvKLm8Y9Lj/HkTGJ90ku2t3UFwZ3FCwHgnLP3enWN0OzsYTG
         IY9SISzO7Eb7Jil2dYVayd0HLLsEQ9XAr1NX+1SFIr+t6Cmmdc7JkbtQ3Hs0vS4RKROQ
         iy6Cp8jwpwygyFJzU2aV7Vh8y0Lv4VO86touWQzbLgdrL5iwUbsZ2HAYKQXaCVtu56ws
         8rUBRNr2UMquvMXmFdpNr6Es1QGiZ7A/bOuzis9OgOIWJ9+k3hY0BAYT94fW5glOhy0d
         uaNQBzYp/tTd4WNDNgqUGvYrO0bgzqlH4sIKDJMACXmxmjrhQPFyQeOCl2JkjN1Vzgb3
         286w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797604721; x=1798209521;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fcrLu6+hUy1Zv64vqIxBbT+67yTDDZuGhoze2phTN4Q=;
        b=J5tyUGwczEEPaSUszdWbdpxMOC6ELIi+3u/NLJajUpYKSEnSj2c/KmdUikPhxalVAw
         2tsIOXR33TfWKD8EQu+YpvpHvwOrAzJxhsqKtKX3de2pGqYEAi2IUsIqO9zkvZD50+Fu
         kMeyMI0bZO8TQijPWeUyuyqf8MUKm8lbDlWGWcSZk2lZ8gqzFFZBBSqk19FmJbRvbA/H
         n0BpgSRKbRlaC4eUdFnQDv4TwHwCHKzOEs6Bl67XZAGBxHUdeYQs/uH67trh2Mcl+4YP
         AVkI/6GQdPaIqLzuCCqVjEQSfmWTboHXsyEcHkIF7CMDDDohsFNktqWkEkcbGCAr6tLT
         ACIg==
X-Gm-Message-State: AB4q+uFVZhsNQWvxhmNlFZoGIIxclZ3pFaCNu6lODX9WbMovp202Z4ek
	SfbL44wTIzq185rJSebLeJhO8OlyGKn3xrc2qZu3MQilW6JPk3Aqlr3yfmae7nbO
X-Gm-Gg: AZFdTZfTpZIfKNky/hr2bx0831U8aHHdIUpzKp4P2IUdWzCDnpTDCsJ6VIzZe6DxYKF
	1D5jpJ/oKbYuuBGHFhPps6oYn1SiCXMl1yC6KMxO97N9F4iXfryNWVZ4mjqST1aNPFS6nY28oMe
	HN/EQqhv41lKfSk8WDXREBAgO858LgCbxbaUNxpnUpFhroPjhlm4E8IVzbXaUYhvhmGvrhLKuip
	qWO2RNBvkBGQ5aChJnHb8muLIJ1J4Bb0kuBjc7nt05xoL4qUlPreVwiseRz2FMJScl42xzNxjXo
	OjVRVOXek9eOcv/rbxDJCauqKjPCRTChnbJ+siQU2Pnu62fTtSaSkOln1XyjXBkygGvT5LU+FkQ
	BXn6l+q57zklPXQWhnXCvCkVxjhpGNCyGde/gnj4gFZCQxman89YkOJmzY6zouVmBJaVjg/Ngjk
	iYjHAx1WgNLV/nCKu8AKkjVrNat8rEdlcHniTbQuvgq246/T895IA79hLiQvSkuOwByz8UOZsd/
	xqW9wJ7XhBf0plxQqDzzcXGFEJszhHFxG4gr6IlzUnL6AlRV/97Zlaz+wc2tphSGe/jUSk09nWq
	mjjiRjExNjIuYxTdte2yMyBvVrDM3euq0VqsJ1w9v7knbFc/bJ5Iu2Lu0zNpRs3/4LH41XDy2Ay
	7Q95QPZpX+KT0gJg=
X-Received: by 2002:a05:600c:37c9:b0:4bc:39a6:e418 with SMTP id 5b1f17b1804b1-4bd9e0ddc26mr87257225e9.28.1797604721348;
        Fri, 18 Dec 2026 06:38:41 -0800 (PST)
Received: from gentoo ([185.119.3.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec9c60c76asm9629474f8f.6.2026.12.18.06.38.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:38:40 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 10/13] MIPS: fix the stale .data.reloc comment in the linker script
Date: Fri, 18 Dec 2026 17:38:17 +0300
Message-ID: <20261218143820.2840195-11-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218143820.2840195-1-eagle.alexander923@gmail.com>
References: <20261218143820.2840195-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_063845_347260_3618F03B 
X-CRM114-Status: GOOD (  12.62  )
X-Spam-Score: 1.5 (+)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The comment says mips-relocs shrinks the relocation table
   and the PT_LOAD filesz, but the tool has never done that in Barebox: it writes
    the relocation data into the reserved section and leaves the si [...] 
 
 Content analysis details:   (1.5 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  3.3 RCVD_IN_SBL_CSS        RBL: Received via a relay in Spamhaus SBL-CSS
                             [185.119.3.191 listed in zen.spamhaus.org]
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:32c listed in]
                             [list.dnswl.org]
 -0.0 SPF_PASS               SPF: sender matches SPF record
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
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: 84AC6205A6F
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
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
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
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	DMARC_POLICY_ALLOW(0.00)[gmail.com,none];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::32c:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: bjb6cxbx4kjz4ttksex7ikhqkftt7bor

The comment says mips-relocs shrinks the relocation table and the
PT_LOAD filesz, but the tool has never done that in Barebox: it writes
the relocation data into the reserved section and leaves the size
alone, so the image keeps the whole reservation. U-Boot removed the
shrinking on purpose for the same reason, because it moved _end and
broke features that rely on it.

The comment also names a section ".rel" that does not exist. Describe
what the code actually does.

Fixes: 28ed10d6a67c ("MIPS: relocation: add relocation support")
Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/mips/lib/barebox.lds.S | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/arch/mips/lib/barebox.lds.S b/arch/mips/lib/barebox.lds.S
index 7dda8b80f1..da90fe4c2a 100644
--- a/arch/mips/lib/barebox.lds.S
+++ b/arch/mips/lib/barebox.lds.S
@@ -47,8 +47,9 @@ SECTIONS
 
 	. = ALIGN(4);
 	/*
-	 * .rel must come last so that the mips-relocs tool can shrink
-	 * the section size & the PT_LOAD program header filesz.
+	 * The relocation table is placed last. mips-relocs fills it in place
+	 * and never shrinks the section, so the image carries the whole
+	 * reservation made by CONFIG_MIPS_RELOCATION_TABLE_SIZE.
 	 */
 	.data.reloc : {
 		__rel_start = .;
-- 
2.56.1



