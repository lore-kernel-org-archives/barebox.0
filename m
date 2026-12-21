Delivery-date: Mon, 21 Dec 2026 13:51:29 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xfcrQ-004EhY-34
	for lore@lore.pengutronix.de;
	Mon, 21 Dec 2026 13:51:29 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 29C1D205A65
	for <lore@pengutronix.de>; Mon, 21 Dec 2026 13:51:28 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="eamx/iSz";
	dkim=pass header.d=t2datacom.onmicrosoft.com header.s=selector1-t2datacom-onmicrosoft-com header.b=MSBQYkyd;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=fail reason="SPF not aligned (relaxed), DKIM not aligned (relaxed)" header.from=t2data.com (policy=none)
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797857488; a=rsa-sha256;
	cv=pass;
	b=NTJonQSAVur8ZcSsxeQzZQQ1/F53c1vtyJVke++eHcdlkN3rnn/ij8q8R2hBfk8/t1K1eI
	96jfwIc8vwlHzLJpwtI8QzNcRk6usskWGM1TCZjapKhhOKluBKhJ1KopLCAgqBoc6si1xq
	9byNKzLsPK3jD4WcHteiyR6FSWWHE2t0N9ttutiEacA4fjAgvTrCQrHtAdzNfCIXoU5euT
	qtSR5sSouuw3tZKcslZ/2H9v3ZRDbg9aYySB+zd61runLaSgRzJ6e9KGfiD5Svoda4RITR
	nhKiDpiKuZG/iHtooMgX3xs8VZDnzaYua+DQUvweTJ44dU1bQ40WTXn03oiO6w==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="eamx/iSz";
	dkim=pass header.d=t2datacom.onmicrosoft.com header.s=selector1-t2datacom-onmicrosoft-com header.b=MSBQYkyd;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=fail reason="SPF not aligned (relaxed), DKIM not aligned (relaxed)" header.from=t2data.com (policy=none)
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797857488;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=pXah5lQ++Tj4XpoFOrg3JGQ9kd3w+0x4ixoQ+vIm0uk=;
	b=XeAqEwt7uWV2AG0/sqlg0kOFhMgIqzlwYI7q7Bzdr24wGOZgM7CjTa6g/EFwTIDAUbVRCn
	2Kdn61NtkL0Mbv1FddgivLy8E0h7Q+bAs3KZR8mt+FgGGbhvHsjBteJtx4sAI3GH6YGILJ
	k6fiu8RBQ/xbeLiXSzJ6Nw79omHUmNBIeFZ/L5+f+GGpv4aW2XN9OAT2QFavETAInN7Ymj
	ABw4QQmnnZrJdvY4iM8xtlaPOjYaClhGQ87JFS3t1R0RiYO128pplxyP3CagWX85Gmj1Rl
	ITwKvfl5stmEBZbTPjcPlqzpJS2MfO60ILe2qgpwtgzHidxYge4WL/HChAvmoQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:Cc:References:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pXah5lQ++Tj4XpoFOrg3JGQ9kd3w+0x4ixoQ+vIm0uk=; b=eamx/iSziOGDKMj9rjHF21j2+t
	PR85MLqJ0zM0x8NUD09E5O3AR/wvFD6ZptRMcvkwAb9Jmn8uW3IILmFrG8BMZrgMkEttqQz3jue99
	f4L7lE9K01U5Qww+lKjUbmWU+0HYR+L6v6GxRxRQ4momnO1YQv/zR9pZDVlFw6dbPe28Ue19Bnosw
	uQePn2N3+QV6m1DYVxrDhjyX/spA6YXrocJTfjl97AzSxL3Iw6vfpk+3opS2pFFavqnDAiVsHAIa9
	7wPoibthNdE8KtMCPJG54YFvuiFX+LtXVHcdfzUb1+LSHsmRP1Z4eHH5wp8SX7I7lDxXZRsJFHBx1
	/wn/SYgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfcqI-000000081NR-1Riw;
	Mon, 21 Dec 2026 12:50:18 +0000
Received: from mail-westeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c201::1] helo=AM0PR83CU005.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfcqE-000000081MP-2pIo
	for barebox@lists.infradead.org;
	Mon, 21 Dec 2026 12:50:16 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sAWBczSNmjjE3xuXDulQsFQylNyBiSdboDno50fWvTXQO951p1F4lbxFhmMRxzKCWyf3L5BIJkJlXGSjFDhCN8lP9kn6fhLBFt/bXhsMCE/y13RYvN8jZNpxXO+rflgUg5uuioZHXTeW8gFcQJOAQB4FBpbiR+yMNxK4tlpozHltpo6zXURuO8cGgxwGjY+XRUjkayVAIdGH/SLuju6i7qMzhyemTZrKJJELPHz0pqDBXrbD6OpAXhUTZJFni2tO/GU89ttiNskwJTIIBk96LZTPugeHH2eo9UomuBqEutZiQ4aU0lYvQsm625UJ5Kfh37uMkkEv0infoDcP6PANwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pXah5lQ++Tj4XpoFOrg3JGQ9kd3w+0x4ixoQ+vIm0uk=;
 b=meLcHzincxa4vTitFCxkO13kd8+PNJanrrFjMYqUiw8jnP5hJszvC32DGBAX3WnnT7qUHBAQK1y2oZi8ZkUDVgnwn/FWH+s0Vc/n2nXCswnHwhI9Rm/TgIq5jEJgfFpR1F334HJNUfpUctQKn9+hqgDwIkWo5bfyaBMo9/cMwNz9lobGEysk02Rmc44zO5kTUD9feDUD+ff+3Rv1BdcAuSLIPB5OziVAaRPdrbP2plHKyJzKahIBcikbs3+EYT4bs+IfrEA9jqsCE/Ca7IrcVfOGVJ3tLHPD4ieGiORHzj+mvk8X71Zb3nX+Tqf9GXl3wyEaKJpbLjGBIWHOrxQ1jA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=t2data.com; dmarc=pass action=none header.from=t2data.com;
 dkim=pass header.d=t2data.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=t2datacom.onmicrosoft.com; s=selector1-t2datacom-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pXah5lQ++Tj4XpoFOrg3JGQ9kd3w+0x4ixoQ+vIm0uk=;
 b=MSBQYkyd2HmsJnCNNPpmpk3DavI4xf7Pgu58aB7mkAeUHgGwxdKZpE+5WZ8QgejKCCO7FtiiM5T2t+i8GEn6ji2/JtdBjaO75nnwpPKXZ//5KDoklaa8daHgSnLhyDQYXi8TlbgqOk7wCKoqMsOZBfX86I4qpFAXCoAO1Qeqv2A=
Received: from PAXP251MB0394.EURP251.PROD.OUTLOOK.COM (2603:10a6:102:1dc::12)
 by VI6PPFA87B724A6.EURP251.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 21 Dec
 2026 12:50:06 +0000
Received: from PAXP251MB0394.EURP251.PROD.OUTLOOK.COM
 ([fe80::c8e9:257a:7136:fdc2]) by PAXP251MB0394.EURP251.PROD.OUTLOOK.COM
 ([fe80::c8e9:257a:7136:fdc2%3]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 12:50:06 +0000
Message-ID: <857a8eaf-cb0e-43c2-b208-d2132d36a270@t2data.com>
Date: Mon, 21 Dec 2026 13:49:41 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: LS1021A secure boot
To: Renaud Barbier <Renaud.Barbier@ametek.com>
References: <MN2PR07MB6416BA8C79BE2960A2C755A3EC592@MN2PR07MB6416.namprd07.prod.outlook.com>
Content-Language: en-US
Cc: Barebox List <barebox@lists.infradead.org>
From: Christian Melki <christian.melki@t2data.com>
In-Reply-To: <MN2PR07MB6416BA8C79BE2960A2C755A3EC592@MN2PR07MB6416.namprd07.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: GVZP280CA0062.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:150:270::14) To PAXP251MB0394.EURP251.PROD.OUTLOOK.COM
 (2603:10a6:102:1dc::12)
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PAXP251MB0394:EE_|VI6PPFA87B724A6:EE_
X-MS-PublicTrafficType: Email
client-request-id: a02e78fb-c519-49d1-9e7b-85809230d394
request-id: aa7eb6e8-11a0-4bab-6570-08df5f60f062
X-MS-Office365-Filtering-Correlation-Id: aa7eb6e8-11a0-4bab-6570-08df5f60f062
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|10067099003|261022075727099003|261102123227099003|261022105027099003|261026121527099003|261021121427099003|261026140227099003|261028144727099003|6133799003|15056099003|56012099006;
X-Microsoft-Antispam-Message-Info: FODP7JFbE9RBGrG0BSPGacQes669BQPYEDmieeNxq4JlKIU6jLamTnWj49PFe7210nl7XuerbmDRMXdwwoPMVoF0Os+BcMuy69r+Vy5ssoegNLS1vV9Ypt1/9ZJbBxz9Q4XoHUrV7TOFtPwszFTdOEAS27UBWCnCIU2jS4hXbvOoMgdIIyepv6kuXhhLXhg543bGecp5GjReFN98nzQ8IzY6M/wqJ/FXIq34t2rU1isvmBMBWPZIMlA9EK+kfvGDYPwOoEtRhNPSZtgbLMStl/F+CpwBv3uI3J47JSGUpLuxe4Tv0rzfQesSQsiWtJzbcUpPy5XqJxvpIGZ5o6VY8MDbyV5F7AC5bs6Ed4kg2pfs8AlUzId3QzClthzKhFgsVoiTf0a+iiRfU9aTe9n9FvHnflQtN+mPvXgdOQr6hspaiEVDc3TV6NmBSXiL/X0SwoduLNydc/GAqt3An7iJRttqUSsRIj++daNYmTTnH/hzDOnn5JHJQWgGqQdClJMnDwERI1iVaMuTcRqN2bvGQ9ILUhgsK4R+Glj2xz5G972UYsMID1s25kTVkuKqSDo207+uOM23xnM4/kSm1lSiHWN6dHo6tw/zvTXqV4UYCPAs0TNaWsp/f42YNTjhfbBikBqvwhRKx2/g+d1YUbamWcfIBpvj2lZFIrwG7nwkSt4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261022075727099003)(261102123227099003)(261022105027099003)(261026121527099003)(261021121427099003)(261026140227099003)(261028144727099003)(6133799003)(15056099003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?V2VhbU4wWFZmaFYvemc2MXpPUDMxUHJIcGE3YW16am0vRlRrTFdMVlVmRTFv?=
 =?utf-8?B?d0dtWXl1bGpNQzM3VVRqd1c4NUUyOEtyUEFLYTRzL3N6SG1nTjdKc3ZnemM2?=
 =?utf-8?B?UHRIN2thenVZaFNmaFJXcWlFcHNZZWg0bjB2dDJJOVFlT1ZWM3NWYXk2VWJS?=
 =?utf-8?B?YURKTW12NVZxSitZSTYzUG4yUzVHZFdyRldwZU9yOFBPK3BEZStmNVhyRDBM?=
 =?utf-8?B?OVdRVExhWmFKdjZESHpRMHgwR0hYNlowOTIwV3VGWStMYjdxcGxsZ3VSZEs0?=
 =?utf-8?B?cXpRZWIwZnBoYnhQNjJFRVIwQjJ3c3pKRGp3cFo4djlZaURKcDZoMFM1ZHRL?=
 =?utf-8?B?dXBGOUN0U2UxUU43QkR3NnArYnJHUDZYcDRzYy84T1d4ZERqMnZ0ZUh6Wlp1?=
 =?utf-8?B?cUZpejJLRkpUY0w4bm90enZPWHJFeWR4M293VXBLc01UbXBlNkRuaElLcnh5?=
 =?utf-8?B?MldpZENmWnhua1RSZlBxbklHSFdKZzFiY0RFV0trTkZkeVlvRytsSXhYcGtn?=
 =?utf-8?B?RXA2dFhjRGpuNktUYTVkTUt3TGpxajJ1RXhjanJQMGVTUGtxaVVoZzhRQTBj?=
 =?utf-8?B?cTBibThkaHVHM2lXbVRGbzhENmFsMTR0TTF2dEQxTjJ0Nm0rL2JyaTBaSFd0?=
 =?utf-8?B?em1SOTNiMktodnB4ZFJmSEVrb3dqcEZQbC9vVnUrTnJnWVM0SW5Uc1A2bGVJ?=
 =?utf-8?B?dXZVNkY2TGowUWFJMndYUEpUYXdVTmlWVVF2NXZxbHYvaEN2aHNHSTBiaXl0?=
 =?utf-8?B?WDVoWG5BRVJRSnE2UldaVEo2Zi9Ra2VxK09yMTBxMjYxbVJlcGdTZU05Q001?=
 =?utf-8?B?L2R1UG5rb0p4QVhIR0xUSHNrQ1hjUVpRSjZhYnhIRzQ1ZDlKUkI2T0xDcUxH?=
 =?utf-8?B?ZVphcFNBU0tWRU5FMUN5L2tHUkdSZUUrd253blVxZERidWVYWDRmQmpnNW9N?=
 =?utf-8?B?c0luMnFJN1pHaTlhV00xRUc3akVZZGVpbE1JR0U0Z29UZ3FXa2MxTzh1TUVS?=
 =?utf-8?B?N1NZeld0RmlTYU5CVjl4THM5cjJiZlJKZzJUeVZpb3o0OFkxOWdpS0ZQQkM5?=
 =?utf-8?B?OVpLT29NNkxMbnpORytvZjRENHg2VWtHb3drczVUcXJKd29qTURwMUJMaUxy?=
 =?utf-8?B?bDJ4SHlmeUJOZTZTTVNrRlNtOXFYd0oyOE1wRzVmR05mTVNFOGFoMlJGMm9B?=
 =?utf-8?B?Q3F1eGRQb0VTRU1Lc3ZsRVIrQnltSCt6Q2c4RXVRUFEybW1QT0hLSmJ2Sk5s?=
 =?utf-8?B?YnNyTXZtbG1VM2lhUVBDcTJLUENFMXdDekRQbEJsVVVFZHMzZmJ6RlpDK3dB?=
 =?utf-8?B?RHVRTmg4ZjRCdW1SVU1PWTRYQzhIRzd1NWtkS0drdktuWmpBbEc3WnFVVWxD?=
 =?utf-8?B?S2lxSXgxYXFMaXUxL1pwejZyMHpiR0puSk9jTXBuZTNHM2hQU2IwMnhwaGoy?=
 =?utf-8?B?bGtBcHRicnZmbk9nRUNLZ0VhdlFaeGNYQUpST2txbUhyaTVFMzUrT2VVWXF4?=
 =?utf-8?B?UHBnMlk5N3ByU1lNeitpUk5wSlkxVGdQNVZxRjFnSlFzditLd01FMWN5UUJo?=
 =?utf-8?B?eUtWdTRGWTBYSlgwZHdudXE0SFlGQjZpd0dmYUFsWEpMOTRpbWo5UWRGb0pS?=
 =?utf-8?B?R1FlbHRLUWtVSzl0eHNrRitCUFVyNG5oNlJiRzYva1FBWWx5YUhEMFFvZ0Zq?=
 =?utf-8?B?UHpRL0EzZ3dLRW12WUJYdlJqVGFBZE5vYjMwNW14czdjdnlnVmJIbDhkWTBQ?=
 =?utf-8?B?dUN6dEl6R0xmV0JiK3d1S2hybk1sMm5tZ0R0UkxxVlNJeTA0MUMrQmlnS3ZB?=
 =?utf-8?B?M0V1cEFCUWV5Q2Zld1Nzd2xFcG96QmUzZ2l6eHJXUGFCcmRObVpKNmtZd2hi?=
 =?utf-8?B?TmxnQWg2dGljbytRUFpkbHJkNDhsMzlLbUJMUUo2K3pVdTAvTjBJL2NLTTgw?=
 =?utf-8?B?bmJOWDJCN29tUDFxOUFVeWF2UFROSWJ3eGxHVFMxSHo4cjVzMisrU1owUEtL?=
 =?utf-8?B?ZGQ1RmNVWlA1MGZxRTZhbEtjdm9YK0t4aVJ6Q0NaejJhRG9ndXpVZ0xGYmNK?=
 =?utf-8?B?bkt4dk5TaTZtWjFrYWI0bXNKV1pjclorSXk5cGN3TmZJanBxdkhtMTNEWjRi?=
 =?utf-8?B?WTdBckpHS0NmWGhWYUpmWjM2TjRIQkdSWlBHRWd3K2gxQ2xMMHZjTTh1MFZv?=
 =?utf-8?B?VWdDTEk0SU54dENBSnlHVnNsQ3E0ZDU5cU1PSkpVZW1RdkMyMy9SYm96VENH?=
 =?utf-8?B?UjBhS3RSOUxwSWFBNkJNWndTR0lieGlpbkhQVlhkTFFvMEpCU3ZFWnFwb0Zz?=
 =?utf-8?B?WG40T2txUDFDOVdWZzdYbG54K1VUUkJISlRxcnhOdlpWaDdPR0RKZXFFMWY0?=
 =?utf-8?Q?GcJEyxikb6zBZUZ4=3D?=
X-OriginatorOrg: t2data.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aa7eb6e8-11a0-4bab-6570-08df5f60f062
X-MS-Exchange-CrossTenant-AuthSource: PAXP251MB0394.EURP251.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 12:50:06.6018
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 27928da5-aacd-4ba1-9566-c748a6863e6c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gEaMXBHwOv3sk1zz4HoTJ2tb/ReG47wKOisTB0/7CF2uNa8fSAeeq8xHai0NZpH3Dln785u3vWAKfRIFW3lcXswRC0YRVUiCa5qqmxfvpIo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI6PPFA87B724A6
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_045014_728016_981B28FB 
X-CRM114-Status: UNSURE (   7.58  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hello Renaud. Not sure I understand. The CPU doesn't usually
    care much what the application thinks about secure boot? Isn't the LS family
    just a normal PPC QorIQ with an ARM instead? Trivial secure boot is just
   wri [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a01:111:f403:c201:0:0:0:1 listed in]
                             [list.dnswl.org]
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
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
X-Rspamd-Queue-Id: 29C1D205A65
X-Spamd-Result: default: False [-12.22 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-2.91)[99.63%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[microsoft.com:s=arcselector10001:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,t2datacom.onmicrosoft.com:s=selector1-t2datacom-onmicrosoft-com];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	MAILLIST(-0.20)[mailman];
	R_SPF_ALLOW(-0.20)[+mx:c];
	DMARC_POLICY_SOFTFAIL(0.10)[t2data.com : SPF not aligned (relaxed), DKIM not aligned (relaxed),none];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RCVD_COUNT_THREE(0.00)[4];
	RCPT_COUNT_TWO(0.00)[2];
	FORGED_RECIPIENTS(0.00)[m:Renaud.Barbier@ametek.com,m:barebox@lists.infradead.org,s:lore@pengutronix.de];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	MIME_TRACE(0.00)[0:+];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FORGED_SENDER(0.00)[christian.melki@t2data.com,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	TO_DN_ALL(0.00)[];
	FORGED_RECIPIENTS_FORWARDING(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[christian.melki@t2data.com,barebox-bounces@lists.infradead.org];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	FORGED_SENDER_FORWARDING(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	DKIM_TRACE(0.00)[lists.infradead.org:+,t2datacom.onmicrosoft.com:+];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	RCVD_IN_DNSWL_NONE(0.00)[2a01:111:f403:c201::1:received];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: u8imy9uzftpzqwg8cgj7yj7h98w8krdr

Hello Renaud.

Not sure I understand.
The CPU doesn't usually care much what the application thinks about secure boot?
Isn't the LS family just a normal PPC QorIQ with an ARM instead?
Trivial secure boot is just write your configuration and pubkey hashes in OTP and sign the binary and off you go.
I haven't looked into the LS-family, but suspect it's pretty much the old Freescale stuff with a bit of rework?
That "old" secure boot is pretty straight forward.

Regards,
Christian

On 12/21/26 1:39 PM, Renaud Barbier wrote:
> We are looking into using secure boot on the LS1021A.
> What is present/not present in barebox that could allow the use of secure boot on the LS1021A?
> 
> Cheers,
> 
> Renaud Barbier
> Software Engineer
> renaud.barbier@ametek.com
> 
> 
> 
> Abaco Systems | AMETEK
> Abaco Systems Ltd, registered in England and Wales (02151516) at 2 New Star Road, Leicester, Leicestershire, LE4 9JD, UK.
> VAT Reg No GB 927 559 189
> 
> 
> 
> 



