Delivery-date: Mon, 07 Dec 2026 13:02:43 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaXQZ-007HnH-1B
	for lore@lore.pengutronix.de;
	Mon, 07 Dec 2026 13:02:43 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id DDFEA2020F0
	for <lore@pengutronix.de>; Mon, 07 Dec 2026 13:02:42 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=SN7WL1CR;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=sCmtGjVm;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796644963;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=4emYI15TN0q1ZjlfmfkfTcu8bgJOHVdT81f6Y5PJi9M=;
	b=TvqwSZ6BiBjR12jlpbvsBkJVDwMV6/LLVGMrXGcvKPttG7sVrL4Q4AVhMJocO+3FX0yCFM
	LfS62K02gxFDxSGpPGI2Y2F+iawJN2MTXo6JMDRmLDOyjp53uqfBK1BjsRrLuYCyLoar5H
	bq+K8mgGeIGCb+UyxoXs0LuRTgdOqvkHWxV78YdCdXZRedx4P4V9M95H+AqNaHsUAjoIYK
	nMNyhQ288trZg7udGqroWYNRAiclEWgAPofqbNilQWRmdir03qtcLyA+/GPzYrsTercar2
	1FoDha6/gmenucJGzGiZwBy6gIfomOyJ2PUF3SGTxHhqu/xdn65iBRf2T+ESCg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796644963; a=rsa-sha256;
	cv=none;
	b=QLfUONrHzv4ylcZTpRpQ/nZJLigrWlL93nX3oZo/aqSP0iO4lxHtfcbhW9Bw6RHuG04Egn
	x4Aeg+CvHpXDXtabomokq3RVmTM/NtRCLsKM2bju70BMxoTKh2RWQ4UhsYfWWaM9d/3aeh
	LWgzTtjPanhkaKM+1fRBrNqRk5/TcgrWnrG8k3UgKWhcZHz3pFiDdDn2wr44l62PCIJrss
	C6doUIpRpnFlHdNMTJxefbcggn3JK6+uEW87wSv8nw+AOPSDBCDNMYNXC13HhXcjAVbif4
	YNg+g+Zcb7ig7kOMMXOYvRxqHN0wOMKiqe4514t6EFD0iHj8mATMZhz927az4w==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=SN7WL1CR;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=sCmtGjVm;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4emYI15TN0q1ZjlfmfkfTcu8bgJOHVdT81f6Y5PJi9M=; b=SN7WL1CRIaTEDx
	tswwSBRRiBPvnPEtlDBrC6SqE2EZg+kAUR6Qdh8HhOe5YUWscRnQheMn1cEQM3FG2mbMCaEq5DmB7
	oTtqrfLsWt+tt38U0uZcdZIN64dIz5De657jItmWike52gRmsQ8CSSYzbmSpaKIl+Ici+M9BgwB4p
	IKgq7e2x/66RcjZDB1+hyuY427iYRtwaCH+2NUn+BXWbUuJd4GVgkvmGrqd1VX/zQXPNUedyMunxd
	JkGzel5iXYhO971USpfedp5SaGZa38ZDoNXJXSGKYpG4t6WHvibWE93YPetoy/jbmgxfNsTr4IzOd
	v6Iu6An8ODP1uSUliA4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQI-00000005UwO-25ca;
	Mon, 07 Dec 2026 12:02:26 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQF-00000005Uq2-3Slq
	for barebox@lists.infradead.org;
	Mon, 07 Dec 2026 12:02:25 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso32943515e9.0
        for <barebox@lists.infradead.org>; Mon, 07 Dec 2026 04:02:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644941; x=1797249741; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4emYI15TN0q1ZjlfmfkfTcu8bgJOHVdT81f6Y5PJi9M=;
        b=sCmtGjVm0P436x0tvd3kW6/9UgnY/WjBrL2ZXTK8cvaU77lZjfVLGhdHgCIw0GevJd
         Wl6CwdMBSQdpJpEHuHmJaGzDQbHqYCwgQNgYIpTVrYvM6K2K7Bb65MXy2vlN2v28xAx4
         c4yzlPpUyC/xpfyRWVril10coo/H/0nA3FMUYsBVz8UpCNCb7N9zFcB2qXPY3M/aATFB
         vGqLNUp02ZrqsURy+vfNug2Iyt21KXg3wfYejHXI72dVBHhXBlGvP8mOOb00F1tZoFp1
         E3QAXv7ZBZiQSZ/1bN7OfZWZMGG/Ug8Ex4L4AGScEgm/BHCs/Gn7/EL6XroCJ7Bkfc5I
         hSyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644941; x=1797249741;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4emYI15TN0q1ZjlfmfkfTcu8bgJOHVdT81f6Y5PJi9M=;
        b=ZMrZLZWKj/tOhVughZYA65VEDYR1pMV9KK642coiVrQ0tXi4QYBJlh9Kfa7gI2KmNw
         4SXDR7u8YwQZmYFngOA3Of0dzn9DOViD+f1+x2IXNByYCIsEaX0AT5D138D0AenEkF9R
         wlWBFB7FAP4qhf5NOCxudvpv3GpWZXXXHrIAgMw00PMWMy9OsC8l7NtONhLR+N4Avctk
         PjIGgUqQVnNR3Y2J/2BHiSnOlZUC7DfKgKph610/bSS7y1hpo9R7mG1HweF+V3nWh+7w
         MrXiviEQOSSN/Ll36AJ/MMKJnHXu82Xfa4Pw6ayuR6P3iwEZ2RZqukCtCZEO5hh3Mlpc
         Nw3g==
X-Gm-Message-State: APuU4Z9+FQVskBBsDj5Wy7Janb/H6/5r6BeYgVmshTuTJwRLY/qGdZmb
	vj5HZmtrQRY64PwQ+62eOq8C4Rr3289+JZvA0pWt7lIAThrcyoIJqpV4JwA7SzYs
X-Gm-Gg: AZFdTZf1NVCrcChKQukQ8Tu+maH/tfty2ZEEPGG2FMBKX4OgCGegCSm63rDCFby6BCa
	IwOGsxgxr6zc+uLTB4V+d3vsH16OTiYVnMJqZhF9T+kzYu9Chpe0bNdwXVf7AKNUAI/pcE4PAly
	JGAhvlY2/NlIddhpMr9zq3L+GbUvQT7vyIpAg+Imm6L73G2gkgOFyQQnI/d8jmQKjzgcQmgx9sy
	1V4XG2potBNsTZDeTC0ax1jXn6hwf9MtobTGt2gZs+Mv1Ogky1NwiGpsVa5B+qrIqZ/pUZl/R+/
	0BAWJNWJAj2WvtmKPn9wHfAHgEq7dWagdsU4IcK774UasQkyBvQu0Xm/Qq19/xsG447cYctwYSw
	5+bNFotwesvwTuaP+IQRSrsVJH3ahlsqDohRHjj5I22CcYSnLtJq3U6uUKNao+04WPlAKhdydL1
	JzWcbQTsLoT6X4VFgyF2LMMmJYcwCdbXR2RbdLBpg7W76wvb4eUpjzGqNC2uUYyNS85iLJu2ZnQ
	3x9VadGgURUJ+m7cypNey/AHrLdCt0n5HKoJ5U7cZ1QZqdqffTWZJJwMxusoqhMoDbLsZSxkrF/
	TKSJwY0k/6bNyXgjA6ErkXVjedd0/AS4ag==
X-Received: by 2002:a05:600c:1391:b0:4a2:a9:ed87 with SMTP id 5b1f17b1804b1-4bbeb8b9ce7mr220488255e9.19.1796644940481;
        Mon, 07 Dec 2026 04:02:20 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dce37dc3aesm250637f8f.42.2026.12.07.04.02.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:02:19 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 09/30] gpio: fix reference to renamed HAVE_LIBFTDI symbol
Date: Mon,  7 Dec 2026 15:01:44 +0300
Message-ID: <20261207120205.1383217-10-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
References: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_040223_877577_B15A2242 
X-CRM114-Status: GOOD (  10.96  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The libftdi1 GPIO driver depends on HAVE_LIBFTDI1, but the
    symbol defined by the sandbox architecture is called HAVE_LIBFTDI. The dependency
    therefore always evaluated to false and the driver could no [...] 
 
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::32a:received];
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
X-Rspamd-Queue-Id: DDFEA2020F0
X-Rspamd-Server: mx1
X-Stat-Signature: fbzkmgtfgdrgt1s1op8xwjwygh77m6yr

The libftdi1 GPIO driver depends on HAVE_LIBFTDI1, but the symbol
defined by the sandbox architecture is called HAVE_LIBFTDI. The
dependency therefore always evaluated to false and the driver could not
be enabled even with libftdi1 present.

Fixes: a6a12634e397 ("sandbox: hide sdl/libftdi symbols if libraries not found")
Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/gpio/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpio/Kconfig b/drivers/gpio/Kconfig
index 4df5d92800..7cb3c7610a 100644
--- a/drivers/gpio/Kconfig
+++ b/drivers/gpio/Kconfig
@@ -236,7 +236,7 @@ config GPIO_STARFIVE
 
 config GPIO_LIBFTDI1
 	bool "libftdi1 driver"
-	depends on HAVE_LIBFTDI1
+	depends on HAVE_LIBFTDI
 
 config GPIO_ZYNQ
 	tristate "Xilinx Zynq GPIO support"
-- 
2.54.0



