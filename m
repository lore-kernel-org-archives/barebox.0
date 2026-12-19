Delivery-date: Sat, 19 Dec 2026 15:48:10 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xevjF-003bab-2g
	for lore@lore.pengutronix.de;
	Sat, 19 Dec 2026 15:48:10 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 0F6842017B1
	for <lore@pengutronix.de>; Sat, 19 Dec 2026 15:48:09 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=hokf+ft7;
	dkim=pass header.d=leica-geosystems.com header.s=selector1 header.b=WFseFYvH;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=reject) header.from=leica-geosystems.com
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797691689; a=rsa-sha256;
	cv=pass;
	b=fYec1eIHRBj2lPgsWwyJn2r8QQ1LYEr8jT5Vg2KLLtRN2Sif35g4GeIDkPVwG6iLRCPHcn
	Xg3F+EEtQr8zOpCh0mv5YhNfIAT0+L4bh6/pYzAjXzY9/AMDO4ggAHlq5pnIX1e71729KO
	N6gWIdKr1fILFNjnt1nSLDuN4rdv3aZso5Luf++ZmgwmRCn7de0Vm14OS0YfJj8kDvTFZx
	VR+1bA4wvkvfdRnsNf6os9uNKP7rUvNkCo6v9tlrKlV9nS+ERSILyeva1dL7BDajGTBB2l
	3fanTTQebqNdUHHwdfwlb1BeX/Tow04GnNPdXkGyDJAZHamCpiTp5+zpTloL4w==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=hokf+ft7;
	dkim=pass header.d=leica-geosystems.com header.s=selector1 header.b=WFseFYvH;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=reject) header.from=leica-geosystems.com
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797691689;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=plPqnlhjj3TUK2Asn4ivuDMDa3ZSn+LDGQp1yVl/cQo=;
	b=HiBRKSCs+lyxat6nas1MxwuvxMmGJKva6NrVIgkrLNydtaPP1VypKcf2xs0pHUabGQ1bvH
	OFnUUgzv6PD5hbrXNId9xFx6CZ4YmlN/paeBHHyuYGbyyVS5MMGJI+HmFwQTOYXEMGhqB9
	NJtWVOL8vg4WcRtWIzbKOaeYCd58wM79wJPOhiFNFVuWaEhClNGbk9bVlCbN3+TvJYxADg
	63qEfawBz8yrZqpZqUO329xOkoiVyqm2VztTtlZ6Zh+Wnf/WL1ZZULm15mv9QgGM+3qXIJ
	QXT9ql7shblvQDcLJUo+DWsrhiH+Jm1AT0qhIzTIbejk3HYvMg2tdHYza4c3yA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=plPqnlhjj3TUK2Asn4ivuDMDa3ZSn+LDGQp1yVl/cQo=; b=hokf+ft7iPf2MX
	2Vooiv9S777p50pkgx3bt5O8OcQ4w8NLO4TGi1DewpKW1qU9A+3iXSkYPBCvbkujnb4coeIME5koE
	t2P3oX0wDlhwvCxDS8H8XebQPjAz84PXzjrVQ8//czQBWrk5jBfiGQBiXb5WVVwtuXGFkPwg0Yr1J
	XdbXg9xHiFDXfxG7HM/Qs+kpx1A0pmYa6ckHBBuDzPMox+kRMwza80Tbzbvwdv6FIOTk1IZSfdg6V
	o04ETjKB/FrsbSVBwpwgNYaNvib+/cN/ZgUyCfuq+5nFkYJWHrpi/KovpFQuSpxnCkOLWmT3OGl5l
	2ObrZHu+7wgdFABwObVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xevhz-00000004zN1-01SO;
	Sat, 19 Dec 2026 14:46:51 +0000
Received: from mail-norwayeastazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c20f::7] helo=OSPPR02CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xevhr-00000004zLF-2Ev3
	for barebox@lists.infradead.org;
	Sat, 19 Dec 2026 14:46:47 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hpQBhzXQR9dbkorCOqnXSfUY055ARY93hBB10JLoBVhW96AVJLNIUOJW3ZuA7zglmv7X9e4/tvM7sB767P0+I2S1HhGUJ1Uxf5zLfMuBkdpfahU/Bv19ZexJIIBKmDrC2cDdmc5yNXtC4E+Wi7oMFvvrKqjhaNEhlsXpZwUVhCV5ukyEnAj3E5BkH4gLQqh3oGst0GNJZ0bM4uP7Mbvr7+pS+iJHQ6I6T8b62WuHmllS54c8/6ACsUdLii0QgrCI91aJIvZsqReJNCEz1vFQBE+XT+6kpoXQoGS+YLOZeMjY3mkF0Bf0KdlIW8J4hzZC2FsxriSJSAl5fKoNlqjErQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=plPqnlhjj3TUK2Asn4ivuDMDa3ZSn+LDGQp1yVl/cQo=;
 b=xQMlg8QIEojbrQ0T3gZ7lXuYpWKZC8Pw4II5f5dzHiNk5X/fHxVfwnuA2rrZBiaeX0fWFkjpfF7DRp91kzyrMq11JyqoRzUoL/cqs1KNGRg2j+YotImBZlenUcutU4t3ZxealhC6c6AnWEP0s8M9mrJpAxEEkL/2w6+lkJwF/Ku6oLL1TgmPjFBVI9MCJdwwqqzt13NdUOO2C3+VePxhutLVlsQkd8DJShdNOQPdo+VTA0CfBrd4IPgyrGy4+2vcOUYgxjVXidPJM+c5AJy70SnLXnosmV72A01VswFiJdbax6ls5l5b4lNEad72DQXIwOcNX2iQwFy8kNWgSdM75Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 193.8.40.99) smtp.rcpttodomain=lists.infradead.org
 smtp.mailfrom=leica-geosystems.com; dmarc=pass (p=reject sp=reject pct=100)
 action=none header.from=leica-geosystems.com; dkim=none (message not signed);
 arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=leica-geosystems.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=plPqnlhjj3TUK2Asn4ivuDMDa3ZSn+LDGQp1yVl/cQo=;
 b=WFseFYvHpUBlSZU+T/T7OJ7t1lcpbnIpJIirLNdYCrW7M4itvwK/BPrFcYTdv1tm205ZAqGUioIfEXHSJiFGnTwcwGHqSS9ZlprCZyVCCZlm1/ErL+gXGVm9RK2chU0K4Lpp07ZtAbVBnLavDFWYjBrFDAdj31FNrNx/8JRJ5RI=
Received: from DU7P194CA0004.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:553::35)
 by DB9PR06MB7644.eurprd06.prod.outlook.com (2603:10a6:10:253::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Sat, 19 Dec
 2026 14:46:36 +0000
Received: from DU2PEPF00028D07.eurprd03.prod.outlook.com
 (2603:10a6:10:553:cafe::1e) by DU7P194CA0004.outlook.office365.com
 (2603:10a6:10:553::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Sat,
 19 Dec 2026 14:46:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 193.8.40.99) smtp.mailfrom=leica-geosystems.com; dkim=none (message not
 signed) header.d=none;dmarc=pass action=none
 header.from=leica-geosystems.com;
Received-SPF: Pass (protection.outlook.com: domain of leica-geosystems.com
 designates 193.8.40.99 as permitted sender) receiver=protection.outlook.com;
 client-ip=193.8.40.99; helo=hexagon.com; pr=C
Received: from hexagon.com (193.8.40.99) by
 DU2PEPF00028D07.mail.protection.outlook.com (10.167.242.167) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sat, 19 Dec 2026 14:46:34 +0000
Received: from aherlnxbspsrv01.lgs-net.com ([10.61.228.61]) by hexagon.com with Microsoft SMTPSVC(10.0.17763.1697);
	 Sat, 19 Dec 2026 15:46:34 +0100
From: Johannes Schneider <johannes.schneider@leica-geosystems.com>
To: Ahmad Fatoum <a.fatoum@pengutronix.de>,
	barebox@lists.infradead.org
Cc: Marco Felsch <m.felsch@pengutronix.de>
Subject: Re: [PATCH v1 08/14] efi: loader: verify Authenticode signatures against built-in keys
Date: Sat, 19 Dec 2026 14:46:34 +0000
Message-ID: <20261219144634.2957343-1-johannes.schneider@leica-geosystems.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <d13759f9-4d16-4894-a3eb-7d91c52fdb5e@pengutronix.de>
References: <d13759f9-4d16-4894-a3eb-7d91c52fdb5e@pengutronix.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-OriginalArrivalTime: 19 Dec 2026 14:46:34.0507 (UTC) FILETIME=[BE4E9DB0:01DD8FC7]
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D07:EE_|DB9PR06MB7644:EE_
X-MS-Office365-Filtering-Correlation-Id: fc7dfc9f-6ac8-4180-dc02-08df5ddee0fc
X-SET-LOWER-SCL-SCANNER: YES
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|23010399003|82310400026|36860700016|18002099003|22082099003|261021121427099003|10067099003|261021135927099003|261021123027099003|261022075727099003|261028144727099003|261022105027099003|261026140227099003|261022115727099003|261009223027099003|261026121527099003|261102123227099003|6133799003|56012099006|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info: DfY8qGMo0D24xJ+yaDm6+xhTR8n7LMzarqNmRSXBwH5tRH/xnGTMJXhA5m0TlO8S/Gm49e4D6fQWZspTz2+vOdQizqTbAHcrDjz9ewPRwHk0ywfiriBlvI/OxBJbPGCXaFBROLbEfc97lj+e8nJUtmYewHqYyVKsZzIeesrA6VKvXv7exckFgay9d+1KEfV/HPr4S96/FVHYqbnH2vDycftEwXQ9i4fzpt3nUIqj6H0qacBOek++45SQsoKc6obR6h6qQlGkcYVwWF6pyVgddqilEi0xcc5MPmnDhmzuI7fMlb/PJzdad1VgY6U/XGRs0d91x12qYxW6RWVves5XhdJzfRj+xpVE7pZHXwgcIroThpUB3NBb5Bg9HIlgI/kAmBLLbDqwTI+iTxqjlS7rCCtehtwfuyLUlJBBAqlbyyI4Ejc7oEM1QUaO0vwZD/5R54yFSbKx4QP3fzgbUsVPTKvUwrB4/fJ47b4/rdJLrXyzaYSJmTl7bMiiLmG9SJddiHFNWK5n+2atsHi5f8Y27glPUMsJUAaft3OLbmhfS1l5wZQbhOCjMJQGWhbqkuEgIPXrRZcj0zphoJHYAdZciRwPUKscjOflbpWPEgh/JQfhbUHRPOYw9EzMrd8NSeOuYPFNXlzzkVxEY10G/sMmDCprNLg35i9ywfgogsfVHC4AVDS34vZ87PGBkDOYoo5Ll2b9EY5CDOzn+iOH5LQ8YA==
X-Forefront-Antispam-Report: CIP:193.8.40.99;CTRY:CH;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:hexagon.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(82310400026)(36860700016)(18002099003)(22082099003)(261021121427099003)(10067099003)(261021135927099003)(261021123027099003)(261022075727099003)(261028144727099003)(261022105027099003)(261026140227099003)(261022115727099003)(261009223027099003)(261026121527099003)(261102123227099003)(6133799003)(56012099006)(5023799004)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: qjIeU0H/1zXFDxN2losAjo0bbXlXGVjGrTF+qL02/WfCEAiRHYdMvo8vfXqEq9OJvdzL+qAb/ljkgZAEC6mIWwRrpz+n60ActZKTF684qW1ccCLJHA6Zx5ZXtJ5Vd9tFJW8QLJ3CXxsEo7LssnYZx7ttW5xMG+vCs6xr84DdxIY8ONSqjJv827cUzSXhCnqIrpcmjmzBvVsSN/PtjIghtO9fpCOMKr4SQMJ1u1ipOVYP98Qasn4eyDmq2zDWijzI3Eq13+g04/DX1nnU62IIrACVfIO4lZuX11faoy5iEMdzAOAhKsiRg3OgND+/cxojgs9Z71jasOueNLwkdQusHN9CZNoVRpUh9BKnc/cxtkVeAsk2Tnrbus4FSNjns10g2RnYJNUAmpmzW44cDmsX76lD3MT/1j7gMoQ+b3ea7XjnBS/S8S5WJxYNu+wavNyQ
X-OriginatorOrg: leica-geosystems.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 14:46:34.8029
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fc7dfc9f-6ac8-4180-dc02-08df5ddee0fc
X-MS-Exchange-CrossTenant-Id: 1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a;Ip=[193.8.40.99];Helo=[hexagon.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028D07.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR06MB7644
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_064643_798527_77045E56 
X-CRM114-Status: GOOD (  20.34  )
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hello Ahmad, On 12/14/26 1:34 PM, Ahmad Fatoum wrote: > If
    you are willing to pursue this, I would appreciate a comparison of > the
   options we have. Off the top of my mind that would be porting the > PKCS#7
    parser [...] 
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 URIBL_BLOCKED          ADMINISTRATOR NOTICE: The query to URIBL was blocked.
                             See
                             http://wiki.apache.org/spamassassin/DnsBlocklists#dnsbl-block
                              for more information.
                             [URI: leica-geosystems.com]
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a01:111:f403:c20f:0:0:0:7 listed in]
                             [list.dnswl.org]
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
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
X-Rspamd-Queue-Id: 0F6842017B1
X-Spamd-Result: default: False [-11.90 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-2.99)[99.97%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[microsoft.com:s=arcselector10001:i=1];
	MID_CONTAINS_FROM(1.00)[];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[leica-geosystems.com,reject];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,leica-geosystems.com:s=selector1];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	MAILLIST(-0.20)[mailman];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	FROM_HAS_DN(0.00)[];
	FORGED_SENDER(0.00)[johannes.schneider@leica-geosystems.com,barebox-bounces@lists.infradead.org];
	TO_DN_SOME(0.00)[];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FROM_NEQ_ENVFROM(0.00)[johannes.schneider@leica-geosystems.com,barebox-bounces@lists.infradead.org];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	RCVD_COUNT_FIVE(0.00)[6];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_THREE(0.00)[3];
	RCVD_IN_DNSWL_NONE(0.00)[2a01:111:f403:c20f::7:received];
	DKIM_TRACE(0.00)[lists.infradead.org:+,leica-geosystems.com:+];
	FORGED_SENDER_FORWARDING(0.00)[];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: yib6tayiwahaoy9erqidajcoqrgzcatn

Hello Ahmad,

On 12/14/26 1:34 PM, Ahmad Fatoum wrote:
> If you are willing to pursue this, I would appreciate a comparison of
> the options we have. Off the top of my mind that would be porting the
> PKCS#7 parser from Linux, mbedTLS with additional PKCS#7 features (do we
> need to patch mbedTLS for that or could they live in barebox tree?) and
> perhaps rust's authenticode crate? What else?

sure - here is what we collected.

Full disclosure: the comparison below was researched and written by an
AI model, Anthropic's Claude Opus 5.5 (claude-opus-5-5), in Claude
Code. The line counts come from scripts it ran on the trees named
below; the rest is its reading of those trees, so please take it with
the corresponding grain of salt.

What the verifier needs: one SignerInfo with signed attributes
(contentType + messageDigest are mandatory in Authenticode), content =
SpcIndirectDataContent, SHA-256 (384/512 nice to have), RSA and ECDSA
(both already in crypto/). Trust stays anchored in the keyring as for
FIT, so X.509 chain evaluation is not needed.

Sizes, in code lines (non-blank, non-comment; raw lines are ~1.5-2x).
Measured on Linux net-next ccb81d5e317, u-boot e1dcad5512, mbedtls
4.2.0-98 + TF-PSA-Crypto a22ae75f6f, authenticode crate 0.7.0:

                              in barebox git   compiled   host-only
  A  v1 DER walk                       370         370          -
  B  Linux asn1+pkcs7+x509            4.5k        3.0k       1.5k
  C  mbedTLS 3.6 (U-Boot import)      163k        ~22k          -
  C  mbedTLS 4.x + TF-PSA-Crypto      128k        ~26k          -
  D  Rust authenticode + deps          93k         42k        51k

A) Hand-rolled DER walk (v1 08/14)
   + smallest by far, no dependencies, parses exactly what the keyring
     trust model needs and rejects the rest
   + fuzz target in 09/14; boots signed UKIs on our boards
   - a bespoke parser on the security path, reviewed and maintained by
     us and by you
   - every extension (ECDSA, SHA-384/512, more than one signer) is
     hand-written DER walking again
   missing: ECDSA and SHA-384/512 (v1 does RSA + SHA-256 only),
   picking the key by signer instead of trying every keyring key

B) Linux ASN.1 decoder + PKCS#7/mscode/X.509 parsers
   - asn1_decoder + oid_registry 760, pkcs7_parser + mscode_parser 830,
     x509_cert_parser + x509_public_key 930, key-id helpers from
     asymmetric_type.c up to 470; host tools asn1_compiler +
     build_OID_registry 1.5k
   + U-Boot did exactly this in 2019 (Takahiro Akashi) for its EFI
     loader, and efi/loader/pe.c comes from that U-Boot file: upstream
     efi_image_authenticate() calls pkcs7_parse_message() and
     mscode_parse(), our copy stubs it to "return true"
   + GPL-2.0 like barebox, nothing to patch upstream
   + low upstream churn: ~10 commits on these files between 2025-04 and
     2026-11, two of them X.509 parsing fixes worth picking up
   + the table-driven ASN.1 decoder can be reused for other DER parsing
   + handles multiple signers, RSA and ECDSA keys
   - X.509 is not optional: pkcs7_parser.c calls x509_cert_parse() for
     every certificate it carries. Leaving it out means a local diff
   - a copy that drifts unless someone resyncs it: U-Boot never has
     since 2019, and its copy differs from Linux by 20-240 lines per
     file
   - three times A, much of it for X.509 we do not evaluate
   missing:
   - the ASN.1 decoder, asn1_compiler and OID registry themselves
   - build_OID_registry is perl: a new build dependency (barebox uses
     perl only for checkpatch and similar today)
   - Linux's struct public_key / public_key_signature: barebox has its
     own, holding decoded RSA/ECDSA keys, so the parsers need
     adapting, or a glue layer
   - turning a certificate's SubjectPublicKeyInfo into something to
     compare against the keyring (U-Boot has rsapubkey.asn1 +
     rsa_helper.c for that), or keep trying every key as v1 does
   - the verify step against the keyring (Linux's pkcs7_verify.c
     assumes its X.509 trust keyring; verify_pefile.c from kexec is
     the reference)
   - kzalloc_obj() & co. and the Linux time helpers used for X.509
     validity dates

C) mbedTLS
   - upstream pkcs7.c (still in 4.2) rejects signed attributes and
     present content, so Authenticode cannot go through
     mbedtls_pkcs7_parse_der() unpatched
   - Mbed-TLS/mbedtls#9001 (Raymond Mao, the U-Boot patches) is open
     since 2024-04, "needs-reviewer", no activity since 2024-08; a
     commenter reports it fails on timestamped signatures
   - U-Boot carries it as 3 patches on 3.6.0, and its glue (2.1k lines,
     in the 22k above) reads the added fields, so it cannot drop them
   - your question: yes, it can live in-tree, if we skip mbedtls_pkcs7
     altogether and walk SignedData with the public asn1parse API
     (asn1parse.c + asn1.h 490 lines, plus x509_crt for certs).
     mbedTLS stays unpatched, but the PKCS#7/Authenticode parser is
     ours again (~300 lines, estimated): A with better building blocks
   + maintained, widely deployed crypto with upstream tests and
     security releases
   + X.509 for free, TLS later if wanted
   + licence Apache-2.0 OR GPL-2.0-or-later: fine
   - large: 22-26k lines compiled, 128-163k in the tree, for one feature
   - duplicates crypto/ (RSA, bignum, SHA) unless shimmed to it
   - U-Boot imported the whole tree in 2024-10 and is still on 3.6.0,
     while 3.6.1 .. 3.6.8 have been released since: "update it like
     dts/" did not happen there
   - 3.6 LTS is supported until March 2027. 4.x (4.1 LTS until 2029)
     splits the repo into mbedtls + TF-PSA-Crypto, builds with CMake
     only, offers PSA as the only crypto API and makes the low-level
     RSA/bignum headers private
   missing:
   - Authenticode support itself: #9001 or the in-tree parser above
   - a Kbuild integration (4.x upstream builds with CMake only) and a
     barebox config header
   - the platform layer: allocation and platform_util hooks
   - to reuse barebox's RSA/digests: _ALT headers as U-Boot does on
     3.6, or a PSA driver shim on 4.x; otherwise mbedTLS's own copies
     are built in addition
   - a decision on 3.6 vs. 4.x before importing anything

D) Rust authenticode crate (google/authenticode-rs)
   - 0.7.0 (2026-12-07), MIT OR Apache-2.0, no_std; resolves to 14
     target crates (cms, der, x509-cert, spki, const-oid, digest, ...),
     of which typenum is 16k and the const-oid OID database 4.9k; der's
     derive macros add der_derive/syn/quote/proc-macro2 on the host
   + memory-safe parsing of untrusted input
   + maintained, and recently released
   + MIT licence option, compatible with GPL-2.0
   - does not verify: "this does not constitute actual signature
     verification"; it parses and computes the digest only
   - exposes a single signer_info()
   - largest option, and a Rust toolchain becomes a build dependency
     wherever it is enabled
   missing:
   - Rust support in barebox altogether: Kbuild rules, target spec,
     core/alloc, a global allocator on barebox's malloc, a panic
     handler (for scale, Linux's rust build glue alone is ~1.4k lines)
   - FFI bindings to digest and public_key_verify()
   - the digest compare and RSA/ECDSA verification
   - vendoring and updating 14 target crates + 5 host crates

E) Other libraries
   - BearSSL: has X.509, but no PKCS#7
   - libtomcrypt: has a DER decoder, but no PKCS#7
   - EDK2: uses OpenSSL, far too large for this
   - wolfSSL: has PKCS#7 with signed attributes, but has been GPLv3
     since 5.8.2 (2025-07); its GPLv2 exceptions are per named
     project, and barebox is not one of them

Our preference would be B: ~3k lines compiled, same licence, the path
barebox's PE loader came from, nothing to patch upstream, and little
upstream churn to follow. C makes sense to us if you want mbedTLS in
barebox for more than this, and then with the Authenticode parsing
in-tree on asn1parse, not with #9001.

Questions:
1. B, C or something else?
2. Is the host-side asn1_compiler acceptable for B, or would you rather
   check in the generated decoder tables?
3. For C: 3.6 LTS for now, or straight to 4.x/TF-PSA-Crypto?

gruß
Johannes


