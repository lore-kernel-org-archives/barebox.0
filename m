Delivery-date: Wed, 09 Dec 2026 13:37:44 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xbGvX-000AI1-2f
	for lore@lore.pengutronix.de;
	Wed, 09 Dec 2026 13:37:44 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 5350F205B83
	for <lore@pengutronix.de>; Wed, 09 Dec 2026 13:37:43 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=GJrxXh4u;
	dkim=pass header.d=ametek.com header.s=pphost header.b=AepckwIX;
	dkim=pass header.d=ametek.com header.s=selector1 header.b="ES/50Jky";
	dmarc=pass (policy=reject) header.from=ametek.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796819863;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=U0vL4YhqAxzXNj3gyrTr+cx3ScC/rS3sREP9AiLkT7A=;
	b=YuGb29CrcgELF7YnZjjBirvslR92v+Ts3uNFELE9yy0oPAmxN2zy8hNNbUu8wJ0r7y++IS
	DqTd241kICOirQhZbPQj1B1A00bAvFTlmsXplmcXfUYP8dlrV266FqGhguob5AsMzr5Lqh
	fwi6JVvFJQP7Ev9PMGQj6emUeuWE1lD26M96NQi2EM649vUfyTSndjoJT2wF9kurX3y7ZZ
	du5CHTBOvxHcRsINwueVLrJcgHN1rqRB0uYAVExmHp4Ne6aZN1Hsh55qThdwlR7ZjIM21q
	4S03ccZzvV2UrVZmSbJHTK8+vlfVeOUb8h8H3VOaC/zQPNXTntmwoHyx8XMJlw==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=GJrxXh4u;
	dkim=pass header.d=ametek.com header.s=pphost header.b=AepckwIX;
	dkim=pass header.d=ametek.com header.s=selector1 header.b="ES/50Jky";
	dmarc=pass (policy=reject) header.from=ametek.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796819863; a=rsa-sha256;
	cv=pass;
	b=QdFH6C2+3ghe+TG1kA9rVlbwHivLlArbrUc5+98RqN3C3C1mnsjRVFsnAeGnIASI0FeMH/
	NAokKeUj4cP2UEwStG5DZsZ67XI1cmmdpuodlhH47jA4RofzawN48qfkzTmSPTe/oyqSox
	ehxvdlHCl2tDnobPjwLQVY5kw9jn/VR0jUC8d/vRhQhL5bh8GyawhOxKIMGS1BhrvQec6E
	ce49dNHlZ+ZRIhK/lpJ1M9S5tbgakIdXlRdCUZNB5CE1N4/Wp+H2954oBLqjUTByt1b3C+
	eKY293r1omYjBDjfoytlTf8BKIcmCcv5d3YCQ6YZlnoJ/ZbgUvgtJ82FDZtW8A==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:Subject:To:From:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=U0vL4YhqAxzXNj3gyrTr+cx3ScC/rS3sREP9AiLkT7A=; b=GJrxXh4u5VXDcWXFPJ776RkqcJ
	alfGWmDfNdZW96jC1rfbJYW/eLwrcO8nYXRWmDGdRRgLVkDksdd+/YzdaiYBSwpnI7XTAnQ/xWnZ3
	GmKtbzCwVUATdmDk0OHrjWxY3nv3i7JJfQMH6SEWNY9Flz0GdqNmLPgW8DoK8ANY2if/a5oHT3B9P
	k4YlRyJWc/D8WdlSpUGaOkcOJ45M9e76F/uAQEHlRYLrcLfITz++Jzo/K1GxjSFfrfiiq2OD8dYIc
	PHKIvjQla8HrbMsqgkZ7/KVfcbWigFpHSP2w0W+yHGkugC8MyASlcw7U1nXsZLbcaZB1uuGUf6Q4c
	t7ET8uDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGuI-0000000C0xb-2pGV;
	Wed, 09 Dec 2026 12:36:26 +0000
Received: from mx0b-001ec801.pphosted.com ([148.163.140.146])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGuG-0000000C0wj-2cu9
	for barebox@lists.infradead.org;
	Wed, 09 Dec 2026 12:36:25 +0000
Received: from pps.filterd (m0163890.ppops.net [127.0.0.1])
	by mx0b-001ec801.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASc9N1701776
	for <barebox@lists.infradead.org>; Wed, 9 Dec 2026 07:36:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ametek.com; h=
	content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pphost; bh=U0vL4YhqAxzXNj3gyrTr+cx3S
	cC/rS3sREP9AiLkT7A=; b=AepckwIXUT5ZDEph1ztL2I8X1N8EXdpJxcoh8IHgt
	SMy1ZonK49PjrczUOqJKYKMH/5cWrTgmgU8qxwkB1dP7aZLk9sR1Fe2ao9XhhkPS
	8tlMpNFMLwhjRwcqh/rf+5rIV/Z6tvVh2ru/ObAKlp73gjSiG1ld4aDI11vSzt0c
	EEglcJBNGbV1YUlv2rNMN+zGHIH82trMeBia2klWiuuO5GgwSUlPwVhJoT5wj/xT
	e79MSZ1zRf5oRQgtKU674JRqHxWJCihVAcLsGYILRRDWmk5retmcZulOPBOA8q7O
	3F1jxkPsD4Np+6bMNe+gzoW83cDvT7EsbYpyv5ElwU2Mw==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11010066.outbound.protection.outlook.com [52.101.46.66])
	by mx0b-001ec801.pphosted.com (PPS) with ESMTPS id 4jdygng3fq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <barebox@lists.infradead.org>; Wed, 09 Dec 2026 07:36:22 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uINB6HLeBOeUOPswgC8TpTqvkVXaTX5awgzWZX1RncEJxTSc0G1313EsPnBzowp/3GcgSkYQRfC5ZRsrhGTZ0N9IVD4PTAw+h5XPqfp5Cqfi4RgLC2m848PUOI30tqwnbi4V8X3mbFtAXoVypW0FnKYNtYDO/jyBzzlFfPLv+s4FXUP5lqloHn/uGZw40yQnkhbjnm98fz6YEaAo+sgv+iawR3qDNp2dzzltAE+2UUB1T1ytRtrDg4nQQbpHCIfPK5+fOsTw5zDucqLoPVCmDeHUezns8HOm/+2qccD0RpkJc4u3mbrE5AW6qVpPM+TN4d3cw/Ks6VT6gWJ5fy/kxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=U0vL4YhqAxzXNj3gyrTr+cx3ScC/rS3sREP9AiLkT7A=;
 b=rhYJDcNxyBkQ0Fpo97CreBUBNaBQCnvVcSXEaxvwzZAlGZXCImYihP3/00XBfPS3fLYU153y6HinWFffhvPCnPduLi3IvY2RY4csSqsVx8czW56bsxohPuH6rotfQunCoBuJAchI8/nkM6L1k+PaNCpdLyfqg4QL+GBjC/JNFToCmOcTFoyTCTvgFReyn/+ItkMqjpd9MWyxwcheTGpfbpGfxe3Wckm8TnCDRB3hrKzAp9r+pzd2rtC9BFhycoQE74yeZYw45ceNeEK/zzbJ/vTfzbyzWMOJIoZ0aeeG45QuMGw7lWNrDWGbeWut074njTwRKNLwRemUSHeRzru9vA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=ametek.com; dmarc=pass action=none header.from=ametek.com;
 dkim=pass header.d=ametek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ametek.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=U0vL4YhqAxzXNj3gyrTr+cx3ScC/rS3sREP9AiLkT7A=;
 b=ES/50Jky05GdA/xP7dP5lp/MJCVGgWrnoqIfnkCzDfJ2B+1nw5zaaToxM7pQZZ6d1aECEJlpkjVMwW39P944vvdshhRwVMTt+qE1q3T3XK8UxkgXlQWHwZ69d9ca5Hz/oACPpHVz7+m03cmlMEIPyNL5a7ws71GqqAA3oqOWy5Q=
Received: from MN2PR07MB6416.namprd07.prod.outlook.com (2603:10b6:208:118::26)
 by BY5PR07MB7252.namprd07.prod.outlook.com (2603:10b6:a03:206::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 12:36:19 +0000
Received: from MN2PR07MB6416.namprd07.prod.outlook.com
 ([fe80::3a4a:671f:5b70:3986]) by MN2PR07MB6416.namprd07.prod.outlook.com
 ([fe80::3a4a:671f:5b70:3986%5]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 12:36:19 +0000
From: Renaud Barbier <Renaud.Barbier@ametek.com>
To: Barebox List <barebox@lists.infradead.org>
Subject: barebox: 2026.11 on ls1026A baesed board failing
Thread-Topic: barebox: 2026.11 on ls1026A baesed board failing
Thread-Index: Ad2H2FGTURlTX2PnTZCV1ToEMMIkzQ==
Date: Wed, 9 Dec 2026 12:36:19 +0000
Message-ID: <MN2PR07MB64165327AE77229B58AB49A9EC552@MN2PR07MB6416.namprd07.prod.outlook.com>
Accept-Language: en-GB, en-US
Content-Language: en-GB
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN2PR07MB6416:EE_|BY5PR07MB7252:EE_
x-ms-office365-filtering-correlation-id: 48421ede-3423-4631-563f-08df55f1065d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|56012099006|11063799006|18002099003|261022115727099003|10067099003|261102123227099003|261021121427099003|261022075727099003|38070700021;
x-microsoft-antispam-message-info: rWexSDZL75Ju6ob5lKkDNIxCAAvQDOq6FcfyDnzYS5d2Ii5bGYLxXXEmdhHbN50HnrdNYgwKkWL3Gc6LMlLjK0lZZKvDGPUJtnuOYtIv+9VB54lqpT2fHS/2C9mrVdf0SfNxX+9Odc3+naYbj9ZXp7us7qetJAGQ/4IcrZCe+QmsHe4EW9MenrsNucrFqc2yL2iQs9VehyVj6+HvEIKXoL+WY9M+1QgQDpe15uhR8GKIMnxVTtFcccCzkSKMTBH3YiZocFsqcf3V1iU9gLwTrkCNxOX2rLGbDFde7WjLMV0XAdiqIjK5Tbj0b+18ZIALQj0bOPvLX1x4N6+fQIHnufL9RBGLc5bchCZwLLaanbOezkSsyVCc7CCCX9+DAEbtBUcy6d1v2iYmBitE1phgxWk/fxXurxequYazVozkTMl0VEhzy7KbZ1XzPNbb9UaMVax1Nt/Dtbz+mBuDT6kG051ZHQg9rFmoBp48pUN1MyTa5HhOl9Mh+K01xsDgROOiUtfwbtA6+UoJ+aftcsYsFi17DEsiRw6VptssvWBbfThogXa/6i4QykfK79laNGU2TtGYbAI0CSoVRyGsOqCDAyS0p6BjWfb8km8mmm4NJEtRAwsyPfL6AwN4wTVZVHDtw7wtwsIdELTx/YnXmkQNy3/SoepGRYyJy/Ub8lebINGvpz4qiio/FEE7iFi0YSZKB1xLwnl/MaFTkiwIKLTLADGBoyG444PvANsrhvvuFO0=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN2PR07MB6416.namprd07.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(56012099006)(11063799006)(18002099003)(261022115727099003)(10067099003)(261102123227099003)(261021121427099003)(261022075727099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?Kfl/jsnSdc57kSDg2kIsVL4yQPXynO63S7jeLjvlXAmtphPatv7YlIvp3O98?=
 =?us-ascii?Q?oSvGlqNj8pGChBpgcq3P6H1iSqUBFprKLCjXu86tjAqDeQXtce8nGJnNxTCp?=
 =?us-ascii?Q?mjDMmSbtnqMrEMELHyM3eTb88Wics3GWG9x/vRI5pw9qi3hMytydpqqWAkLD?=
 =?us-ascii?Q?5h3X5RUOWq6qiSDCRtgfmDwRFjFmrSthJmzQkdRsmRSTXB5gHCBuXSBKMaEu?=
 =?us-ascii?Q?daWmt84b0ebHTTy4zs3Yi2TjvnYmEO0EI4htYSibf+BQ1MlnsvrUOhSDZEp2?=
 =?us-ascii?Q?R9Bsi3UCR81ShzFjCO06N4cATsFNUPeypilO5kNH+q3YjKu2jdDUIoyIJTGb?=
 =?us-ascii?Q?dzLLGWMmtWVgRvJQvKJTZH4oG0uJjkWGAgvtx8PuxF4Qad+FQYYOjSB/XdXt?=
 =?us-ascii?Q?4X6hDgdJs6DIfpy0jbmvaoJPOkYWec3IMoq+IpWg7Wn2ytcNiGK5uzjYBRoh?=
 =?us-ascii?Q?SJdwoQ3yzvyNGNUbgWwVJaDR3cjZjcDqNg1PCz1dGQObrBZ7KjG2WTHCWN0P?=
 =?us-ascii?Q?37jEVvGpde4OF7rVNVmbyXKDQa+pK/89QBSa29PQRm/yS49BRVhGoWJQtIMU?=
 =?us-ascii?Q?mTmYOwrAJjMl72bAcxXUnAtFR4oFD7PrVhAAxtWOz5G449w2JdIy/YhPgz0V?=
 =?us-ascii?Q?tkLEb6UDT9QVNTW1+e0DeWuzmjnOLerIkavG+pFXFazjU2oqZ6ibLRxTUyqH?=
 =?us-ascii?Q?C4ElHOWZ6/XUwiJnZmYnzmq8776PvzDG0ecgQctVIMFKHt08IVqvwbilF9ro?=
 =?us-ascii?Q?BJgUwpSS4lwOMnJ5lxtfCBTSyP3q/LL+yIY2uJ8a4ulkL39p3EqmpmPJEEvv?=
 =?us-ascii?Q?6VGK2vaca910u/MHcW0uS/3qf4p9T2a0WmIYpdIfY3HAiOfiVl6BulPHAqvQ?=
 =?us-ascii?Q?W2xnMbWzOBcZHFAjusLmaY38z6zS4DA882eJln4J0UEdBtEi1vkkO+YyWjvR?=
 =?us-ascii?Q?TiNu5c/Uhf9GdGKj9ebNBDag4K0lzWFTUSP9G3GgD7fypJAyOsELhf4za/CC?=
 =?us-ascii?Q?DBA93ZtZlDfc6TH9ijXQHATwAAUjK4dNE1vuwfZEv9pHMlOWPDGPxsH9J7WP?=
 =?us-ascii?Q?alpEddbRj7jcsrAEZAWTc18tegRSzRAe2azgLmJ//OGzA1pCREFdAL8hZHIm?=
 =?us-ascii?Q?R9ZcJAP4EgENDnvSigL0JJ0F7e/SiYnrbIZbBNxnuNajvLGS37fItsnnEN+L?=
 =?us-ascii?Q?Py9Q6v/FTzdngfslhTWLyBo3a/JYNsQyff1Senbu2fTWd4uNW6LJ0vVNh8yP?=
 =?us-ascii?Q?ZTiAuXohfxrZGy8Gms9jD2DjpXeqIBiw+av+F4XbQVYwyYn3Rhi1MRWeUBWZ?=
 =?us-ascii?Q?ZxDYDErplO64GxkelW4FbK5OhXOHCuVON6uZcR97cuAGFmF+Z5j1lCJhPIj0?=
 =?us-ascii?Q?J9LCucqXG9rSmsrtmE3Ti0kkLm+Stgbca0woHiI1JrJ+W4DmakGj2QtgwkTq?=
 =?us-ascii?Q?PbzrQkacPBclXIHBUvB+KPWWe4eAOKIHwiPbU5qFA6eLO3muOPEK52dlyqXU?=
 =?us-ascii?Q?ejRWt/crYdvtq3aiUVuWhLHKbX1aOx/Z7a4L8YdhzmawU6dnXYu875h0fRGs?=
 =?us-ascii?Q?KsIAHa+qfBhQX6Tyq6gnQLmevJ3oGgMP4xbzm/gWnyi4yCPVxAU6rSHsj8sz?=
 =?us-ascii?Q?lhFZH+WKcoSQL0utzzgIcxeVxCj24JAF4uY1fvwJuVIHP62FPXlg7t/Ga9rL?=
 =?us-ascii?Q?yr3FGK0oZN8AYbQhosPMvQzcB426+rwc1MFWsVS/WFuBSYVS8t9yu7Fw47ph?=
 =?us-ascii?Q?MVkq9k5uyg=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: TDQkpXBEqkXwhYvxQXeBeM/AXSWtBnnJvHPs5pZSfguHe8T+7OnicwQuqSszCjnAsNAtx5VteaDzvX5StSFVEE24+o+z28C27Ps85I9H1hXQgoFqai2C6bVXtoGetgNgke8eElj+ic/14pYmM1Hq8dJusXUX1vwS2bpe4XptfdarELQv1mGRijYA8C0FiUvoETALUA+QL6LRyUZpwH7mgIGAYtJ/jqdAz6mqFXgohgHTqkvDjOsapBbQoMr/fjSTHf6lR92KAQSsEe3TRVjFIDkUmD4dqZCEEqOb4lAXgu1AA7/rzkdE0XYNtzABA1hQyWXXYTky0Pi8BGIVVCDtAg==
X-OriginatorOrg: ametek.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN2PR07MB6416.namprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 48421ede-3423-4631-563f-08df55f1065d
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 12:36:19.1081
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 31a88536-e2ab-44b5-837e-5110158247ab
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 7b8tLlNC18D3un08Z56MFcogOgPc9cZKhHk+4Gh27RNaqfngaJn0kG76T4i6KPP0dc4df+Bsn58E3KNqQbRv2Kn8lNZOec7/KSfnmrGs3v0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR07MB7252
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0NiBTYWx0ZWRfX42GbDOJv+EWq
 X2qV1C3+sgU7ohmk0aB/Ea7RQmpQSmXFiBjwKpO1ZReKZQkQM1B4nLAUN9MxLfsl7fpJ01drqSp
 uUXtHn+EiLkzmopqk1E1f1H1YRE0Fm8cyMByqR+7XMhzdHN5Mm0J4ytJNzA9jY9ScMiiEvJJNvV
 pFOy0kl6febw3Ery8UOELx30FRNAUUoPDj0eSU0JSEPUVJwz98OjxafI2BPVCHj5sNY7JGmGvlQ
 JunaoBoKTatKymfDjy0rUSPGam3N04IS485mHATD+L8NPcH36SgwQxhPx+7bY+TCEuJqjQYE8LZ
 S5SC7x4zN3BV78wSUTqfPFTQ4WBQ2lGdODUC+lZUHs9rGf+ce2Wjf4K0akoQnrsZjIXk2FRwfQG
 51iNVgh/LCl/cxtZ+0bOW5/cBEaovCl8VlDH1XGnHWhH7ULsBUFwRIPJo73SgSA6egzgaK00Dpt
 zdY42QLrbPvvK3/QT9w==
X-Proofpoint-ORIG-GUID: FVEL1OPEWwb1WrJWnvE70HdtCWAog_Xd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0NiBTYWx0ZWRfX1J3VeMnhmLBF
 jfsZ+tpF7Rq+NCyOfaLmPCpLQS9FNwlPQluBwATUcS19nloJ+8srRMVtRwHJmg+5waB+NXdJa5y
 SQnUmFoLPcTBMfTSGC51/7NSZEcRdCE=
X-Proofpoint-GUID: FVEL1OPEWwb1WrJWnvE70HdtCWAog_Xd
X-Authority-Analysis: v=2.4 cv=XJCl2ghE c=1 sm=1 tr=0 ts=6b194b46 cx=c_pps
 a=IF27h1RdCV0SK+IF5nJR9Q==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=m3P6IW4lH-wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=nxKGlp_yvOrowMGCFGNG:22 a=3caPR3cHFTz2LH7pyRLT:22 a=EtqbRxyMOUjrHINVpUwA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1011 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 suspectscore=0 malwarescore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090046
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_043624_792041_E272519C 
X-CRM114-Status: UNSURE (   5.91  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.7 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hello, I rebased a BSP from 2026.03 to 2026.11. The board
   uses a NXP LS1026A The board did not reboot and I got the message: !hash mismatch,
    refusing to decompress What could lead to have a hash mismatch? Image build?
    
 
 Content analysis details:   (-1.7 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
  0.0 T_SPF_TEMPERROR        SPF: test of record failed (temperror)
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
 -0.7 RCVD_IN_DNSWL_LOW      RBL: Sender listed at https://www.dnswl.org/, low
                             trust
                             [148.163.140.146 listed in list.dnswl.org]
  1.1 LOCALPART_IN_SUBJECT   Local part of To: address appears in Subject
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
X-Rspamd-Queue-Id: 5350F205B83
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-10.03 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[microsoft.com:s=arcselector10001:i=1];
	DMARC_POLICY_ALLOW(-0.50)[ametek.com,reject];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,ametek.com:s=pphost,ametek.com:s=selector1];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_IN_DNSWL_LOW(-0.10)[148.163.140.146:received];
	BAYES_HAM(-0.02)[53.28%];
	HAS_LIST_UNSUB(-0.01)[];
	RCVD_TLS_LAST(0.00)[];
	FORGED_SENDER_MAILLIST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[52.101.46.66:received];
	RCPT_COUNT_ONE(0.00)[1];
	TO_DN_ALL(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,ametek.com:+];
	RCVD_COUNT_FIVE(0.00)[6];
	FROM_NEQ_ENVFROM(0.00)[Renaud.Barbier@ametek.com,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	NEURAL_HAM(-0.00)[-1.000];
	MISSING_XM_UA(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2]
X-Rspamd-Action: no action
X-Stat-Signature: dote3ap89bgb4676qir4o3g8tqh1c5an

Hello,
I rebased a BSP from 2026.03  to 2026.11. The board uses a NXP LS1026A

The board did not reboot and I got the message: !hash mismatch, refusing to=
 decompress

What could lead to have a hash mismatch? Image build?

Thanks.
Renaud Barbier






