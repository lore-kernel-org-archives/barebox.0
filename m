Delivery-date: Tue, 15 Dec 2026 15:08:32 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdTCi-002Eq4-06
	for lore@lore.pengutronix.de;
	Tue, 15 Dec 2026 15:08:32 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 72A0320297B
	for <lore@pengutronix.de>; Tue, 15 Dec 2026 15:08:31 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=4T8iEcRj;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="bLwu/OJ8";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797343711;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=9HC3dVU8gKnxmSaCIGjKTBe2Pl4Tqy+NsjqPjIOQ03c=;
	b=Gegraw63JkwTm0lSRpvfF2hWGrpqs9wtTn9pZ/EHv2/Y0qJ/a70V40f5LNbRIWKo/lwD9L
	4TMX7/kqbWVKF0/wtUr0j/8qwhtnUSHLMGpGR5PnUANHHf0c4oT91l09s7NR5ocXcF0+yd
	o+Zip6pPEenLRcCv7xdWGUn/gYstfzZLquX0Q36XkaLB7LZgDK5XPAIAPgqAPx9TP62p8E
	kqQmMzIlp+gWThUYFirk9w/lwROrSlSf3jqZKb5MwtSGPB5jai593xZETd9JyM3X2ox0cU
	U1oSyvVTtnZQh8XhxwRnXwXko/8+0m2mTQ5zxu9QvcQxv5iwIMTv8S+u6qKyrQ==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=4T8iEcRj;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="bLwu/OJ8";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797343711; a=rsa-sha256;
	cv=none;
	b=Hfch74X60zDLPT2q/u1SKqWVxpE7uDr/Js+dCNsx4rwsSaYDBMhBFnmU4cU3vwtmKDpmcl
	hRYVt9suARDbXsk35vtEZPFuR+n9u0FRiSzUm/J7fgirhchy2iiqMHo2OwCDV6gg2q86DD
	7ZlDNIPdmRnDsvZ7oNIwCPFfO7TSp0fU9jsvuRbYHbW5zrvNcOkNLGMP5pzi6UN43CHjpr
	oPYLeXdgZ/ZqbQfNhGj7fvLoYus9DNELAxtcrIiBEKZiPBZxDr2wem4ixReYc/iyEfysBK
	3rNkMAiEOSoueJiXNCaXzEB7y6aMMNuhZ93d6gehT8sgLN1Dgwa9r/ZVtIwDBQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=9HC3dVU8gKnxmSaCIGjKTBe2Pl4Tqy+NsjqPjIOQ03c=; b=4T8iEcRj8KxLSCv+M4GDNTs2ne
	FWFNi9NmYKpLN0XvL23slIP3aD0s27QQBjHBQ/2ujCpS9wG8D+8m8Ntma0voMLqZwAQgmjovMTTHV
	e3hvkeV2Fl9ex3Wx/ahZsYF4lTgTINn+1hbcyO77JSMluy1IXXBAQ6nOzKhOEsW7fV5N20He9kxu/
	HXb8SYrQPW4fZQrCR8s27+GupJ/LEJEeG0BPd5gds3d/rnzwxTYk4DWG0XLMC8Tp1uL/+Lxjw/G7D
	R0pXPVSBCdgoHklWFYXv+QPC7D1zz3HMfJ7r7cUHaE2r3XWLeIs9jILDTP+1EJqm4Ro46VfWL5QGw
	36EO9UFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTBT-0000000AmM0-19Zt;
	Tue, 15 Dec 2026 14:07:15 +0000
Received: from mail-lf1-x136.google.com ([2a00:1450:4864:20::136])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTBO-0000000AmKk-2KZk
	for barebox@lists.infradead.org;
	Tue, 15 Dec 2026 14:07:11 +0000
Received: by mail-lf1-x136.google.com with SMTP id 2adb3069b0e04-5c39bb7c053so497520e87.1
        for <barebox@lists.infradead.org>; Tue, 15 Dec 2026 06:07:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343628; x=1797948428; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9HC3dVU8gKnxmSaCIGjKTBe2Pl4Tqy+NsjqPjIOQ03c=;
        b=bLwu/OJ8d509BDqgGxzhMO/mH5G62FYigMgvCGBcwd301zqMqHdF78M5FkEQ+QBe8c
         CFEQbogbTwzutdFi3O/jCtNt/PDVWuo4w61t/AvRdVQPttFk3YqQxjZIVwcd8VMXO4si
         sTRTbHTentKSF2p6/x3+Oa3OnOd39XHXhtO50vJ/mCVFxD0pyHdO79WL86ZUt4hTySyv
         2OeTjM16/Jg+vLd1v1NrkKm63+5xa9QmlPwzxQtv57Vf29E83L0jqvLZh45I8Qxle5Kf
         uAs0ZafSOXkaL583wWyDEWqfPW9u2FZ6irifyXvjpHnVud8kaJ0jyc/FbQWMw4T3yaIA
         o24g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343628; x=1797948428;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9HC3dVU8gKnxmSaCIGjKTBe2Pl4Tqy+NsjqPjIOQ03c=;
        b=kAvKhXJXyXlFMgjv/CvOSSTmlsyOGo5lp/4OOWvYjcq1vWVCtZ8dwhxPtByWqIefy9
         8eb2rSLmYFbX5S2q5jAxDUgm9/lSRmrgvHBL7CRqmQLgTFu6OTEmCHLNI4WxUn+5qd/Q
         e3pBMbuRC1XY10HTim5DY4R2bn9lfFjh8MObH4OVYso5mKT4xGscTfFEwMxreU4pM0/y
         kxaxvOWSukhgIUCe4kOdXsBb9hWNus3izK7XH9RIA+mc7ihbWNBUZW/iVS8/9mJq1PeW
         D65aP+d9CRKptB2mwtP/l09W1zbK4uvCDT57JsRNBc2SpIKkiEuKxV50h8xyrkraD2zM
         RtFA==
X-Gm-Message-State: AB4q+uF0k7oDTsIIf0DSBe7lnB5jOGrMLb4T0DZlL3hsrTpS98UXbeV8
	g2TqFcP3HnDLS0DuDR2IkhTMLGSJpq7XYciCl7/whlPy1rtPblkzBQHNLckcLpjo
X-Gm-Gg: AZFdTZfsTrsBndb9DKb0jD+77AGRn/vWvV4JaHIGreipUaNAXq9tOJijsvJOKbeyrOZ
	k8aN9kwSRGuonvZbn+4OKatD4M1zpizIe9YkH3k7EAK/dEHRbmhSLHeoxkngFTIlnP0Z4f2K2fb
	4ce5vvEQpKlH2O1cBtwmPRPSfVB8SabqWgkB7o9nmxY76JRI6CMqBG4cJ2ItGoipcbaab5xNucx
	raZzFRIvDM05PT2a+5JVfrQfOdlKjI83h2OKOFkatyKO/2p/pvzSU3jG+F0kBzRAe7CA/xtc4k1
	3P5O2juMTL1/vfpmbUWJw+lQyhMA5aXq6suqZ2iWDgzVqWXHKLANb2+hiMywqlVx6cCGakF1VzX
	QwXO8TUdyBjvIs0uMNR4+aIDNKDxRAhNAqqBFK7Q6sg+dl/kyzd9ATAA1hAqSIyC19qRsCxbVhc
	xoL2vKZz5dU3fXx0SP+Zv4BVGs5qAY4mK4KxIZDwCsGKkyYUJRITXZ/30dqpvuK51gz3boXw05f
	YI6yOzzVTFvDUfysrjrfbvjHN1NxDz70STxVzmS9PYIRSIpmMtEdSzpvrdKdj3oTHJTeI2THnE1
	9k9qP9u1VqzgCtw2t0nztYcppyOInedWtMIvgNSan//F+acAW4AXEq/8ECAVZQJGYxe1zqbVFpW
	Oh1Xabm1iihYTWaM=
X-Received: by 2002:a05:6512:39d6:b0:5bf:ce24:b1a with SMTP id 2adb3069b0e04-5c53f493028mr737178e87.12.1797343627664;
        Tue, 15 Dec 2026 06:07:07 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f23e4sm491537e87.17.2026.12.15.06.07.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:07:07 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH] ARM: rockchip: dmc: print the SDRAM size instead of the out pointer
Date: Tue, 15 Dec 2026 17:07:01 +0300
Message-ID: <20261215140701.2223673-1-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_060710_602900_AEDCFE93 
X-CRM114-Status: GOOD (  10.11  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  rk3576_ram_sizes() casts the size[] output array to u64 and
    prints that, so the debug message reports a pointer value instead of the
   detected memory size. Print memsize like the other helpers do. Fixes: 81b2c56c7e9d
    ("ARM: Initial support for Rockchip RK3576") Signed-off-by: Alexander Shiyan
    --- arch/arm/mach-rockchip/dmc.c | 2 +- 1 file changed, 1 insertion(+), 1
    deletion(-) 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:136 listed in]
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
X-Rspamd-Queue-Id: 72A0320297B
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::136:received];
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
X-Stat-Signature: 98g13ki7yz5uyqeqfb7m9wboo4jd63ci

rk3576_ram_sizes() casts the size[] output array to u64 and prints that,
so the debug message reports a pointer value instead of the detected
memory size. Print memsize like the other helpers do.

Fixes: 81b2c56c7e9d ("ARM: Initial support for Rockchip RK3576")
Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/arm/mach-rockchip/dmc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/mach-rockchip/dmc.c b/arch/arm/mach-rockchip/dmc.c
index 0b977b4593..ffdbea9da4 100644
--- a/arch/arm/mach-rockchip/dmc.c
+++ b/arch/arm/mach-rockchip/dmc.c
@@ -248,7 +248,7 @@ size_t rk3576_ram_sizes(phys_addr_t *base, resource_size_t *size, size_t n)
 
 	memsize = rockchip_sdram_size(sys_reg2, sys_reg3);
 
-	pr_debug("%s() = %llu\n", __func__, (u64)size);
+	pr_debug("%s() = %llu\n", __func__, (u64)memsize);
 
 	return rockchip_ram(RK3576_DRAM_START, memsize, RK3576_INT_REG_START, base, size, n);
 }


