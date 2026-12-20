Delivery-date: Sun, 20 Dec 2026 20:34:08 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xfMfY-00409p-27
	for lore@lore.pengutronix.de;
	Sun, 20 Dec 2026 20:34:08 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 263BE20127E
	for <lore@pengutronix.de>; Sun, 20 Dec 2026 20:34:08 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=LUupAjUW;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=odWkEwLL;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797795248; a=rsa-sha256;
	cv=none;
	b=UDZ7xAtM3grxpYW6sd4Kfz8Bz8VN7ONbP1puhNX8e29IRER2/j9WV3ViWW0yNEwFXMF/M9
	Fy78KVC7RxvbTj+mzwWHEBgM2YvWA1+GDCSLSH+UL1rI3WVARpDfATt7aGq3fAIuTpCQu1
	gCC0SlziccbfHdolVkMY3tivGaY/Vs2YprQjT2pNdqdO2J1VrFHY14jBK2Hy9Qfp+p18fU
	25l49ygI7VwTXu17n4XSvvQ3xV3JTsMo22xfzYJ2/RvB7xup2TfzKA8cYqBoUsMPlOTV5k
	FM2Von7WZ3iFGDA/o39gOnhFXBhbUilmgxuZ/AicQ2Np1tFoCnPglBg7qYgEvA==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=LUupAjUW;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=odWkEwLL;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797795248;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=vc6QDVD7hW06tzA7DME9vS3SbwVCKJaa3iJDVASoHwM=;
	b=Da6xhM2ErJbV5jyR2gDo081D+9KWwUgbKYAfNfFiYCPc/O/kIlom8sPe6o+mSlM7o7yhcg
	VwJwN9nrmFcdZM+fLarJvVKk6xnavzWH53LlSPj32Qry5pDTHBpxmtt+71+hOW4t/Wjqfc
	geVfyqrUAA2R7RlwTJ11sZx55ryWWj3ywgVNmEoZYJRvBrB6ooek4BI2iqgM/xZwtheliw
	ch4BnafQvv1SK0cVS72CVFxMXpvHLXIM7ldYzUDzKbkMS0JaaUSrFQeRedXi6fVT34eiuw
	CkHGeS/bglNCsydDZhCIpHB8rqZi7iXbJfnJnBL5A/+q7KuNmSeHNQ08nVVJSQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vc6QDVD7hW06tzA7DME9vS3SbwVCKJaa3iJDVASoHwM=; b=LUupAjUW5MFIP8
	UjupwzVoyxfQjWW3AdjliHXp/Rzy0CP2VzNlJDvwxSp/AT0yfwlTcoo1gGiCKR43Xg9caPjREXR/T
	hnqqn7MwO7K8yVhVfgKONpmZKJEPA5gtLNUNT3ueaAQGzYSJApQNa3a+yAlXA1IV4m0Zl8VU5UmWb
	dO7c4ioHiwMg/XiNI6m0FvfgR6N01+gpCRDGHQgdO7axyKHPPQdVlfe3T5uAhAhgFLRt4iVctj/TE
	/mwPujVNWVYgij1JjKdDAkNMdMgtYSMDWaEvYdQadUGBb7ryd4hKjedMo+uHra2HiKBu7yqvTGMgy
	sNDbiAsnR0P2RDs+qzsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfMef-00000006jWK-2lHh;
	Sun, 20 Dec 2026 19:33:13 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfMeY-00000006jPI-3PPd
	for barebox@lists.infradead.org;
	Sun, 20 Dec 2026 19:33:11 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso29870215e9.0
        for <barebox@lists.infradead.org>; Sun, 20 Dec 2026 11:33:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795185; x=1798399985; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vc6QDVD7hW06tzA7DME9vS3SbwVCKJaa3iJDVASoHwM=;
        b=odWkEwLLLb3tLFWvRWgK8c/8JZK6V+swAx8rrhyemEJwcSFkWsPrhI9uCCcHFwR/h6
         IzJ57N0mDdkwcbZ6nelhDBAyJqvwleLvhF87U51Xh+gJw6NDBmNOjJo2VK8FR5ul/b13
         WGZ7L2vkAe/3D8Xy8wZi/zkFVZL4Wrm25LCYC8IScjgmX+OSqIIqCOAYvjyr5Kk/UEa+
         xggnyi4IRNAUsPEtgGODYRG63pxaoRJ3/FaWVuyx0dvVYupOYh2bTO98fZ+MD08N7yp9
         gxBDpOBFxHTk3fcuAiFIOWFL3RgvxYcP1rSB5b5HknwT6/Gh4dz9EzKyhjCbO7qb87bc
         57cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795185; x=1798399985;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vc6QDVD7hW06tzA7DME9vS3SbwVCKJaa3iJDVASoHwM=;
        b=adKB2iRgoWfZGOS9tN62yIUB2wyvzwRjq2q5diXAnmPgryIv/gLmatTPIJa/ecPtoS
         CrBE0S/I5BrDGdZv7k3bQFvo1uAo6voidQtb6IpOr7tVix6NSpBFyxy+8o6frhBrWs3G
         eh2v8qZyJ51DQ0jaqjIK9XhHL3j7d25r9NH4vba3/OG1fH2G0APLVvFGcGZmbVF2cLb0
         JtyCI05z9mJxT+bp9EH7WsRssGbizZKJXWRUNi8WBt6anf6pebu3xOQ7mkKeEE20HfM2
         ezFWNuHk2vByrF1N+Z4pSl6zrpxpjtdvS/k+eMYbrJozZKPDvMCVewmBrXOGc7aOHZe6
         r+mQ==
X-Gm-Message-State: AB4q+uEM7GKri0RlQQ6TuT/ThnWX8R4nk3je3vxadZaE/2+/CQLbRRsb
	LKGTdrm9G8fvrIDYNG7UC/F7Xiv3d0f9M7UAT1I4qk4CybcTlXR873PU1SUpwE58
X-Gm-Gg: AZFdTZcv2kqePuUVgRqUzt2zccDFK2w4BlwzjBTGHQNGPRkJ+rb8XLXk8i8geNFBqoK
	7YxhnS0mGbIWGo9igW7c0jyCSOXsn9dx+Lm6ommjrFhKUPOpAqf3TUrHdwcKeA6N5f6HeJxBGtI
	yZtIpZ14+uT19bVKqE/ePzDmddcPhO4g1DPfFnmeEDB3WxJys3sCRyQzd2vkEC5wQfrn8bNBv3/
	mDmdC/jFGEn/NE75uY6bpSvGCdE1wk2v1djUVzqM+kIsjK8ESvdcF3U2Bqd5MANUYdhKFevSZ3V
	SFHyjsmSnzlEHR77I3D/jDdNfD5uqrMP+UYudq1zwfqfA/5o6pewzLfEVHy4ty2GxfsL6brvI0p
	qA/xqrxyD6HcaYl8VPbXVXRxAGzal4ciMm38J50q5zcVrPRDGLF230Rf3mFWb+didF/qj/HI2VX
	0MdME5Y7WVcdis2zI7jyJd9ffiJ51hsPr/DWjsvTYzbfdtVGAlqS/O1sxx1eROdJ0TfzRClqhzj
	B2W9jZy5w6dz6KEEIHn0qxh9S1yaM3qhyNVS3UENfxa+ovd7DGRVtOS3HkrrAz1bhucNVImtC3Q
	SWsUSUQf49lHdGoH82491nP5lW3QYSmVBXOtBv57Nuxid1kOxvAtB79zhGoOmeAG0zyHGT3fJga
	8lsZE8B+xlDr8
X-Received: by 2002:a05:600c:310f:b0:4bd:9cbc:bb6 with SMTP id 5b1f17b1804b1-4bdb2574963mr86946995e9.12.1797795184896;
        Sun, 20 Dec 2026 11:33:04 -0800 (PST)
Received: from gentoo ([185.119.3.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419f78sm12319372f8f.31.2026.12.20.11.33.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:33:03 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 10/12] RISC-V: mention memmove in the string functions help text
Date: Sun, 20 Dec 2026 22:32:40 +0300
Message-ID: <20261220193242.4121126-11-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220193242.4121126-1-eagle.alexander923@gmail.com>
References: <20261220193242.4121126-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_113307_213948_12C0B568 
X-CRM114-Status: UNSURE (   8.54  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  RISCV_OPTIMZED_STRING_FUNCTIONS also selects memmove.o, but
    the help text only names memcpy and memset. List all three functions so the
    description matches the Makefile. Signed-off-by: Alexander Shiyan --- arch/riscv/Kconfig
    | 6 +++--- 1 file changed, 3 insertions(+), 3 deletions(-) 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 SPF_PASS               SPF: sender matches SPF record
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:32a listed in]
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
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: 263BE20127E
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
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
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	TO_DN_SOME(0.00)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::32a:received];
	RECEIVED_SPAMHAUS_PBL(0.00)[185.119.3.4:received];
	MID_RHS_MATCH_FROM(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FREEMAIL_CC(0.00)[gmail.com];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	TAGGED_RCPT(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: 1wsxi8tp5nofxwps58ck6e984bdpissb

RISCV_OPTIMZED_STRING_FUNCTIONS also selects memmove.o, but the help
text only names memcpy and memset. List all three functions so the
description matches the Makefile.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/riscv/Kconfig | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/riscv/Kconfig b/arch/riscv/Kconfig
index 40a79b6834..221028b8cb 100644
--- a/arch/riscv/Kconfig
+++ b/arch/riscv/Kconfig
@@ -80,9 +80,9 @@ menu "RISC-V specific settings"
 config RISCV_OPTIMZED_STRING_FUNCTIONS
 	bool "use assembler optimized string functions"
 	help
-	  Say yes here to use assembler optimized memcpy / memset functions.
-	  These functions work faster than the normal versions but increase
-	  your binary size.
+	  Say yes here to use assembler optimized memcpy / memset / memmove
+	  functions. These functions work faster than the normal versions
+	  but increase your binary size.
 
 config RISCV_EXCEPTIONS
 	bool "enable exception handling support"
-- 
2.56.1



