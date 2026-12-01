Delivery-date: Tue, 01 Dec 2026 12:41:47 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xYMF1-005CTq-1q
	for lore@lore.pengutronix.de;
	Tue, 01 Dec 2026 12:41:47 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id F308F200033
	for <lore@pengutronix.de>; Tue, 01 Dec 2026 12:41:42 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=aKhpf47t;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=jcfyx4Qm;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796125303;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=rhSNH/fCvj7HZL0OH5lKB1tsh+miS5ZpkCna+A3XCuM=;
	b=UoyXUOe76gq+DmXHG5qdIfvzaGDKBm+LLi9AjILZC2DiPZ262SMyBcxhhd6yyZOvIN7w06
	BDcpgZ1xOZdO2ZQnhNX+o5s0lkHNZS47sfImRdVTO8TfNDguaKmUQq4gt8Jyml0lzlk6u9
	ZdmPWooDNTfQ0DyVxH0NdeDejZWXm8YGxBuSlr3jc5TAFiDkz63Xn2WJS+nui1uWXssNwi
	kHJNhFEv5x7wMkV1JMf/9YEftaorAhFi+MmiY1Dmchw5XShh7OHam1gwyF2Z9LpYQlp0qf
	b1l2ezTEPSacA91XG1rzfz9gv+xFtbry1KNJ/AlC6I6ut8nufCUtBP3tSQ+VJQ==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=aKhpf47t;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=jcfyx4Qm;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796125303; a=rsa-sha256;
	cv=none;
	b=e6LP5bLRJEDkrZthWWLOEAFHf/D12mHKjeVurObk4DQ9erERS+svXeikldf3q5cdpxl5Am
	ccAmaitQLWbnFNvcgFxaFkzNELE+VgLqxDBzUtzjeCIXCkDxG3Ud30ptXGqf+bKOUk4jJy
	8y7vVxOm9UJ1HGPqxNFR0E4EqSEa3SPeY3k6qntfH38cy3fgUWH/diXxybG+u2drZ4qV5z
	jP8Exl4mW9vcd77YnM13NBamI5hRIkCmwj0jWplV6OP2IfjzqobEXpFhSjO8CKmNuR1cK8
	cTu6cyWWC0hJkxR+8bAMSbme/w+p0zSGKN0kxFWs95nSMvoXPc2rpYA7ks3NLQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=rhSNH/fCvj7HZL0OH5lKB1tsh+miS5ZpkCna+A3XCuM=; b=aKhpf47t1wkGvaAivTx5PHtgDo
	3YfPVWjPV7tcX7Ln8GrEiCXx5Jj+zEYGOLbMM3VzGRZJTCwxd/e20o/1waqGWU6w6TGIqn27mt25M
	etGXmnF0F6rpNYaFHNb2ZRpcbTJ23HldvGyQMO2+GIh+Fi/rk9/RaNLGDAVoiRHhwM9P+maCnmvJz
	wtmAmVgB9mL126//+K8uHE2MhM1xg68dQR9UpaBxAg3Gq7/nCweC+f6NX7NaJJVplAwDNFvulRBLb
	6956RWU00yGgvS5zhsi+RGWJT+sM+y7F8s2sfSoRZLyszzfID/u+QBfjr9qbJYarLqmhHfiRpPB0g
	joBjOmxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMDk-00000007dNc-34xk;
	Tue, 01 Dec 2026 11:40:28 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMDh-00000007dM0-2SFf
	for barebox@lists.infradead.org;
	Tue, 01 Dec 2026 11:40:26 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c505b2e1cb9so2059572466b.2
        for <barebox@lists.infradead.org>; Tue, 01 Dec 2026 03:40:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796125224; x=1796730024; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rhSNH/fCvj7HZL0OH5lKB1tsh+miS5ZpkCna+A3XCuM=;
        b=jcfyx4Qm0ikomCmOb2xTIhQ+d5WM9xcveFeRUoVf5alPTHH0aWEczUZ3P72oLcPI/f
         r//FzTyHeRoBJmC8lyVEDlmg8/y0G+vRwS4eAhaCfBZ2rKrNgJcagaewoU3XVdtTFhrS
         7TVutVHmUD/LQgrCeQ6TTUq0Lpj5vGpm6vVt86uxKlR5GmUmbEwYmiEraf0SMwAlRpNZ
         mSaIi/0r7dkd1NUH/qmGbarpqV1A6owg7dRkeSGf7qOWdaij01Manozi7zat9X6LeJb3
         /hkcIqT+yABDUKNnReockBYKZRe084sg3VseHphJM5d5ilNYzKdOAIYTSROByLupQc0i
         DNeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796125224; x=1796730024;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rhSNH/fCvj7HZL0OH5lKB1tsh+miS5ZpkCna+A3XCuM=;
        b=dS+EfQU+XAqKl2b56/v0VaVbXoK5YYmwCgSKB41SM3S0nj0arMdVZFxVCGoyQwmqTG
         GA1qKo402d6+Q+9VkqhiW5Rpwp6X68CIIHBYr+SUA39zRqvLKDq6m9yNmYydPI++Lh1G
         qGxM8fdZL1RM+DVCPt0NFX87PWDYd+BM9npY/M3LxZre7/QD/YciyEanQ2Vfl16ZH9Mj
         CDyz1SEXQM8wTfm3jQymtgloD4TFLreIJty8U8F/GmjZsg7CRZbo0OGwhyumkapT1O73
         bpYoseRkikgR8BBcHJwzt+CBgp0kflvQBVkz/P3YrtJH2bjMGne6lZFqClg4oGfGo6kv
         HcxQ==
X-Gm-Message-State: APuU4Z9pzAjthifsLqtLQ0Sd6k3Y2u2Z4IA0NrrzM3Mu/pdQjuVW1f1P
	cChtONbndiQq5fM/egY/1dMLKq0ZpChDJZIf8hcM6DtpszB5fUehxhhrk4KWLkrS
X-Gm-Gg: AZFdTZca3Gu78xLPiavEBZgX/nVkeQfMdnui18mhkV3wanUS6rwsYp9bkYxqfHAR2St
	t9ONxuARKxfPkAxP4wZ8XNsjwb4b7u/AT2fI7JytNvM3p1cF2sBM0TXPKOT34QvrzIduHdiYCqw
	BoClGIM2QaJTABd38807pwMbGbwaeOf/rkby7WCB3vptx9iQebpjTJpojUM++YMqwr+Nfr02oiC
	X5NUuMpTPjqAveULF/z065pZ2JpoLq38PDFnqGhqm17Z0K50DlHN/iu/ijk9DsSeg/kvdvOE0hA
	b4MdJHIxopIpRksNJrP8i2ZWeenOsYM3Qp+CIsAA0qyZSfdq/bal/NhKSj2r1NHa499ZsutiZwF
	CYX/ileaWfk6bb25W8WKEYrr+b0eXy1q1eUQcZKhPqhGdyu8K1Lo76Zlgzdd+0nJKBnPnZ3dZ6P
	6/+vMXJbQNALHTt0hiCe44kgy19UMT6vcjTRc3SoCV7sYuBMBQnCNf3o0AcDeYlEAV/wHsbWdqn
	NGi9l7cMG9gxzWRCCGWcxp1MbZFHNeEUbekh6yZicTPwLJJHZFxF8O/YknRV26Tqf99hJ4JqnB3
	Bhc/W9lQghiwU85HVj/1cQ3G8bHZSx/6hg==
X-Received: by 2002:a17:907:5c5:b0:c33:ca5e:8ddb with SMTP id a640c23a62f3a-c51a200609dmr1667285266b.28.1796125223356;
        Tue, 01 Dec 2026 03:40:23 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc5396sm1238503366b.58.2026.12.01.03.40.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:40:22 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH] phy: rockchip: inno-dsidphy needs COMMON_CLK
Date: Tue,  1 Dec 2026 14:40:19 +0300
Message-ID: <20261201114019.983860-1-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_034025_625291_DD2951B1 
X-CRM114-Status: UNSURE (   7.52  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The driver embeds struct clk_hw in its private data and pulls
    in the clock provider API through <linux/clk-provider.h>: drivers/phy/rockchip/phy-rockchip-inno-dsidphy.c:218:31:
    error: field 'hw' has incomplete type 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:635 listed in]
                             [list.dnswl.org]
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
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
X-Stat-Signature: d73qr9m7g9t7rmujg9w65xfaysfnke5q
X-Spamd-Result: default: False [-7.41 / 15.00];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	KNOWN_LIST_ID(-1.00)[barebox.lists.infradead.org];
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
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::635:received];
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
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: F308F200033

The driver embeds struct clk_hw in its private data and pulls in the clock
provider API through <linux/clk-provider.h>:

  drivers/phy/rockchip/phy-rockchip-inno-dsidphy.c:218:31: error:
  field 'hw' has incomplete type

The header only declares struct clk_hw under CONFIG_COMMON_CLK, which the
Kconfig entry does not select. Reproducible with ARCH=x86_64 randconfig +
CONFIG_PHY_ROCKCHIP_INNO_DSIDPHY=y, where COMMON_CLK stays off.

Add the missing dependency, like the sibling PHY_ROCKCHIP_INNO_USB2
already does.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/phy/rockchip/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/phy/rockchip/Kconfig b/drivers/phy/rockchip/Kconfig
index 1d9f02b434..970ab3e0fc 100644
--- a/drivers/phy/rockchip/Kconfig
+++ b/drivers/phy/rockchip/Kconfig
@@ -3,6 +3,7 @@
 config PHY_ROCKCHIP_INNO_DSIDPHY
 	tristate "Rockchip Innosilicon MIPI/LVDS/TTL PHY driver"
 	depends on (ARCH_ROCKCHIP || COMPILE_TEST) && OF
+	depends on COMMON_CLK
 	select GENERIC_PHY_MIPI_DPHY
 	help
 	  Enable this to support the Rockchip MIPI/LVDS/TTL PHY with
-- 
2.54.0



