Delivery-date: Tue, 15 Dec 2026 16:25:52 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdUPY-002Fwq-2l
	for lore@lore.pengutronix.de;
	Tue, 15 Dec 2026 16:25:52 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 4E55A205C5C
	for <lore@pengutronix.de>; Tue, 15 Dec 2026 16:25:48 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=5C5QVsZv;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="GfO/w/gS";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797348348;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=FFEo0k2Khsdw35Yb/g9oJOsPznXbu2pR4L+VhvmtSW8=;
	b=H6Hhmw100awHp3D29Brnphra9l3G3Vs4E3Ows0s38ZZFVRTG0Htp/gIu6MBPzBdKI8mYTv
	R3pj1XBuTy7J/Ms/PUQ3Dygc1Hdz/ureGPWgdGwRgl4Z97P5DsUqu73K2iNKhX4znEvuI7
	+eEpsqB8gCPim2FqbZLVMo4cWr5yVG/GzKGZ/DoDNg34ACp1HN80y2LX7XUqnyV2XXfEan
	flCmYGfKrCrBClMFdo8EhDfqiEpPidrMtXQhpwlnjKGDOmtY/sSmto1Rzceu6pdj6DoFz7
	mzmXmRO1GuzGw13gxRunW2uCW3DHI6KYV1ksdZA8K4a9AnqbxR329WlXBlCftw==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=5C5QVsZv;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="GfO/w/gS";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797348348; a=rsa-sha256;
	cv=none;
	b=SCb3inp4jzppj2X82SWAiz+Ela7oS7YYyQRji3xFxetkGvG5O79WCvGXiaFav1dhS1/X51
	gmd4v2D5c8ISz6GcJ8HO2NdnJgIM7pPjP4PepgAoX9MafI8MS3GyzoKbV26GBO1IEJrjVV
	J7TMwPOeE0aFvBLuPPBAnXRP5XciUJUlzZ8j0G/NFMZCjDCHVuls+I/iDquG5BBBAlcNKC
	UzNloz/Lhx6AmWrQEVV2fZkecx1E604+OWyXyMQNCTwfzHBopQ4VQS2bboCKppz/v+57RW
	JKsM2yWzYnGKAz3pCeI/xFpBTOZYK40lEidMYZtME7j8/X8dTPXvExEV9Rq0JQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FFEo0k2Khsdw35Yb/g9oJOsPznXbu2pR4L+VhvmtSW8=; b=5C5QVsZvN/JLcS
	oKCU+M7cIKSvMaNJ9Pc9OX6PsBQgdtkX9+Br+TiN3U81MBjJcmBFmoHh+P5SY612kSv6gPPIXXlCa
	6xH0ggh2wwbVdPmfqYYh070Y4dEyNbgw0CUSQxkuwn/md9tuEr32Ozu6pTduBhktIRvPP8IEq6tet
	ABxs0ol3CcQ0+zuImyzvO6Q7k9GhFWOB5JZeRiV9fGnX3OoTklatFgeh2gVa5j/Ul4d4ocOPnsMWS
	uP/fMHIoSlxhuIo6HmeD2db1KFILG4NgZYlWjOI7EG2Lt58yTa4uQfkWagV2iZ5U5u3ZfYlqoFGs8
	1wzPUjYqceOUL7+Yz/YQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTFH-0000000An7p-2tBe;
	Tue, 15 Dec 2026 14:11:11 +0000
Received: from mail-lj1-x234.google.com ([2a00:1450:4864:20::234])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTF3-0000000AmsN-0U5X
	for barebox@lists.infradead.org;
	Tue, 15 Dec 2026 14:10:59 +0000
Received: by mail-lj1-x234.google.com with SMTP id 38308e7fff4ca-3b02ef6d3fbso7645391fa.3
        for <barebox@lists.infradead.org>; Tue, 15 Dec 2026 06:10:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343855; x=1797948655; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FFEo0k2Khsdw35Yb/g9oJOsPznXbu2pR4L+VhvmtSW8=;
        b=GfO/w/gSpJgqaYi/q78OqERYUsRvSlvdkLTgG+uZM0QJkrWmkF69BxHjwOtgEpzr4G
         uejLnxtFCWjG4LgBuTFVo7hUxM9Ga4I+Qovm4ArQbdgw7T9I+DQ2EEiORQk3ONPepQNg
         YMEvbysH319SoQyTNWGwtXIUfCWUnw7WN42HOcIVHwCrNQhX57mTJNVHiOy659kubvno
         0D8OnAfz/+KOaIyyDMBm9OoDVum0U6qJXKvY4K2nZ4TS9PJCeQlhEBo03lCXPpDRyKa7
         sb1TBW+wo+wn7MGjwd0olM6Sy3LrI3f3ql/YaJmOas3a/mNzr4bfbJETtG/VVHMd0wtG
         Z2YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343855; x=1797948655;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FFEo0k2Khsdw35Yb/g9oJOsPznXbu2pR4L+VhvmtSW8=;
        b=BEhw+uTuKCxAz9Z3SPfa8zHHyx8zPb3aFQEcpE1/MllmqwBlCBIZgNcuP101cs/2En
         aKPVe5sz3myCYQKDrBMDq4KSTGUS3iZX+oFwiSVAcol5g2mEsdLuCpoCqp9G3fzRJq/l
         tuNR1RVXA2RNcq/Fmp6MAU7w32GBS0NumnZDC1BE+pg4vhhnz8hA+11EStqND6QczAg1
         08YEj8YzUmqTWVjSuPHvXl834gvduh+iWml9PdNpnPNNP9Gx706sOzqX/UCYIddhsTU+
         qIzgPsDJdnS+yIIY2mEc840rOTxtvEH5Ji1rYTEpWOA/ydNdFgGG0ddwoNHLvJn3ZQKm
         7WLg==
X-Gm-Message-State: AB4q+uG+LVAK1ymZp2/yQuwmbZrEEy1Tjh70d6oSDOUpd+CZWB+IXuQ6
	IPh3PBnfj6hS+4v6JAnD9Q8XbHsQjV0pkeXrApBnWtx1F948h4kCVPE+3uOeHfEq
X-Gm-Gg: AZFdTZdahNOvyI7XnXo3IeDMIVBHQFrsfn+48cl4jL7QI0VW5kvLJSpLawAw31xiMj1
	LsUm0Tudk9JxOR3tTy137ljXzBGlLekryKdjge4jDBZgpjEnPglUuv6+y25Vf4SihW2pJ2/nksT
	DLriUve6jYsSSxeqOeD3Mtafsq+Ro9jS8aqCbvXjk5VXnxo28seatd5UxO9u7/0IIzg+d4yRcMB
	yu7iuDnQacnmRE3lPXdzSidQccMn7afoi5ZKJNYPRHGnrVOpxn2AfPiW7uNKkMqtwrA+SPY0IR+
	hvsoPyizkFEAx1iA0C71Dpw3jHrwH7ykyibfoxMHtU6ZMaqjsC2P8puK5lc6er5cF4pwwe+/11i
	5VFsBCetleOJYh+TAb8q96Kv4bHGCMlNwv/zNhIBm0PBfqdu4432BjVKeL9I3dbewX2kw/K/H+6
	ZgYChDzIlVaj+N4DQ8MJpT4CDyLcOhCThoKT9FeIPcp5R//V4cUB0sT5KubGi0vNAv+hgnWKtij
	fnJMaJRTDrNovtSJ6f0f9F8ePHJpS9/kO+yshr05z0arFUH20Yg29lzyp5x0mGQ+j+kEnB7HJ1F
	J4MWHX7pzFXjbE28xr5lVh4CwtQ95OG9phDcNTdAGVNy3wkhVwFZ8WOCn7GLUfXyZmJxtBwmyDv
	RCwb3CNRCNopV9bY=
X-Received: by 2002:a05:651c:3137:b0:3b0:3528:b613 with SMTP id 38308e7fff4ca-3b4c19bb979mr23511381fa.7.1797343854741;
        Tue, 15 Dec 2026 06:10:54 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b8d9d7db71sm4601801fa.9.2026.12.15.06.10.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:10:54 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 12/17] ARM: rockchip: drop the unreachable RK3399 debug UART option
Date: Tue, 15 Dec 2026 17:10:31 +0300
Message-ID: <20261215141036.2225194-13-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215141036.2225194-1-eagle.alexander923@gmail.com>
References: <20261215141036.2225194-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_061057_179239_188C3020 
X-CRM114-Status: UNSURE (   9.57  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  RK3399 support was removed in 045dc2101a ("ARM: rockchip:
   Remove support for RK3399"), so ARCH_RK3399 no longer exists and DEBUG_ROCKCHIP_RK3399_UART
    can never be enabled. Remove the option, its entry [...] 
 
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
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:234 listed in]
                             [list.dnswl.org]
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
X-Rspamd-Queue-Id: 4E55A205C5C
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::234:received];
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
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: cc3jcka1ptqp8gj7osdugaknnbtgmodk

RK3399 support was removed in 045dc2101a ("ARM: rockchip: Remove
support for RK3399"), so ARCH_RK3399 no longer exists and
DEBUG_ROCKCHIP_RK3399_UART can never be enabled. Remove the option, its
entry in the RK3xxx port prompt and the matching block in the debug_ll
header.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 common/Kconfig.debug_ll          | 11 +----------
 include/mach/rockchip/debug_ll.h |  5 -----
 2 files changed, 1 insertion(+), 15 deletions(-)

diff --git a/common/Kconfig.debug_ll b/common/Kconfig.debug_ll
index bd6fd5208c..a491030699 100644
--- a/common/Kconfig.debug_ll
+++ b/common/Kconfig.debug_ll
@@ -257,14 +257,6 @@ config DEBUG_ROCKCHIP_RK3588_UART
 	  Say Y here if you want kernel low-level debugging support
 	  on RK3588.
 
-config DEBUG_ROCKCHIP_RK3399_UART
-	bool "RK3399 Debug UART"
-	depends on ARCH_RK3399
-	select DEBUG_ROCKCHIP_UART
-	help
-	  Say Y here if you want kernel low-level debugging support
-	  on RK3399.
-
 config DEBUG_SOCFPGA_UART
 	bool "SoCFPGA Debug UART"
 	depends on ARCH_SOCFPGA
@@ -507,8 +499,7 @@ config DEBUG_ROCKCHIP_UART_PORT
 				DEBUG_ROCKCHIP_RK3562_UART || \
 				DEBUG_ROCKCHIP_RK3568_UART || \
 				DEBUG_ROCKCHIP_RK3576_UART || \
-				DEBUG_ROCKCHIP_RK3588_UART || \
-				DEBUG_ROCKCHIP_RK3399_UART
+				DEBUG_ROCKCHIP_RK3588_UART
 	default 2
 	depends on ARCH_ROCKCHIP
 	help
diff --git a/include/mach/rockchip/debug_ll.h b/include/mach/rockchip/debug_ll.h
index c2392d71e4..afd119db56 100644
--- a/include/mach/rockchip/debug_ll.h
+++ b/include/mach/rockchip/debug_ll.h
@@ -45,11 +45,6 @@
 #define RK_DEBUG_UART_CLOCK	24000000
 #define RK_DEBUG_SOC		RK3588
 
-#elif defined CONFIG_DEBUG_ROCKCHIP_RK3399_UART
-
-#define RK_DEBUG_UART_CLOCK	24000000
-#define RK_DEBUG_SOC		RK3399
-
 #endif
 
 #define __RK_UART_BASE(soc, num) soc##_UART##num##_BASE


