Delivery-date: Mon, 21 Dec 2026 17:50:13 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xfgaT-004ICH-1E
	for lore@lore.pengutronix.de;
	Mon, 21 Dec 2026 17:50:13 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id A8224205CB2
	for <lore@pengutronix.de>; Mon, 21 Dec 2026 17:50:12 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=tkBXdMB3;
	dkim=pass header.d=ametek.com header.s=pphost header.b=WIKl6bvR;
	dkim=pass header.d=ametek.com header.s=selector1 header.b=u1NRjlpL;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=reject) header.from=ametek.com
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797871813; a=rsa-sha256;
	cv=pass;
	b=E12zDfWsnQQfd0iBzkbM8pgh5A9WKWXMQzr/yZd1JLfw7F1jLtOxDx/s9BCikBst7kJ2Kt
	bXcsjEMdFPbBqUotqWKs2OH58Go0xx0+vfNUuym9ycKyXUlwEqRrB+5q10MP0xL8BVYXTn
	eFfoQK6c19pye91km+XgdqHVScDBwjh2nBcGDwOJKsOOKmbbQdTCiEN2MNjNdiujDMrpr8
	MjiM3t2A3PGb1cqWll042VLHUDCiEvukt4WahkRWxt3QijQ92omppRInpHMzinZmqchmEh
	/vEf7+1XNvHb8Aly2kuHD2mTGbO78uhV4Cxu13ef8K2XrncWFRn3fH++mfEx0A==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=tkBXdMB3;
	dkim=pass header.d=ametek.com header.s=pphost header.b=WIKl6bvR;
	dkim=pass header.d=ametek.com header.s=selector1 header.b=u1NRjlpL;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=reject) header.from=ametek.com
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797871813;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=9GlCuMeHeLM1R8rvcNe+zOuY/Pbd5IXFEx0kbIakYzk=;
	b=fEZLS1BWIp9pW6rpcYv0tZsbZffmtYj60EeMWo7jTiDc7EJtbwDa7dnZHYPiXxaWwQCAL7
	pfNpOTiqmVMQ/sEYKjRbyV73Wg5obrYZwhFoNzyy2yuUWxEZrmKWBO9g2iBr06qe1558it
	jllq3VjbNafQFUCmKoBFWlcFhEf/oWqINn7fE/g+BtdNPIP+DfxZ81Wen/TuyySq6Cazfi
	3pU3LRo9YMa2r+jOtE3BM1pQWZi6wRe4CJ4I09okwyX33fdOnu12hk1T8an8/r5Cw158uY
	X/e/0XWgMg3lIt4W2HfLusI+yQKrRRm5aluSWQQFHAqy1kUajIYYUnBbNpl0hQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9GlCuMeHeLM1R8rvcNe+zOuY/Pbd5IXFEx0kbIakYzk=; b=tkBXdMB3F8sBVyQWY0W5jGCgxS
	FjPzde1ByPm/2Oq4++/OF74pRyrgvC3yu/3ekZ4fuuj2BgLVy1uOSZ/pzKToNyqwANfpUVPx0y9Je
	hzmxhcwnCn/XeK1gXDFOPh4JCl1dzwCnlRWsyFfLHP8r5y17467NN6iFJf4D8e2uWQp5sk4VxMR4N
	rThl5+w++nalM3+NWy9FjPD2N3CtrkROFsxxDLiBxk5o/hZn7Kff6jE8NPbSEd273q9TpfvhQMep5
	b2BmFy6p52QbOoIHRjM+QcDMza0AKJJqAKLmxECSaN2AY7hxO3m3soqDomnNmDphVfJI8FVqRXHPy
	iCCo+Opg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfgZI-00000008b6o-0b1F;
	Mon, 21 Dec 2026 16:49:00 +0000
Received: from mx0a-001ec801.pphosted.com ([148.163.144.146])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfgZF-00000008b5h-2Uan
	for barebox@lists.infradead.org;
	Mon, 21 Dec 2026 16:48:58 +0000
Received: from pps.filterd (m0163886.ppops.net [127.0.0.1])
	by mx0a-001ec801.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFUIVE2076220;
	Mon, 21 Dec 2026 11:48:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ametek.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pphost; bh=9Gl
	CuMeHeLM1R8rvcNe+zOuY/Pbd5IXFEx0kbIakYzk=; b=WIKl6bvRcB5Hj0fzlES
	mVkUyxKapuqpPS8bOCEDqlmuQjRMtoL5YPemdxvKa49zSDRPoTvwklWkE5/q4KEZ
	dnQSz7d02b48AVIImXCib13akTgBL5ArV4Xh+6ocn3TE40sSK0VIiCgKnZKp0HAx
	de58/pAwQSxmtruMBJenVFl23CRrTil6UOgkTJ/rpTnqC+jx5xNmP0RSbdds5Dyy
	jxZy9d7RCOJUMSmd0xzopr4pTZ5VMAB0J69YZ70A/g3kK8HHM62xBgFAJ4zrHT+l
	2TmDI8S86XiuE+3HlP/UHryQZ9POtN0jiKiqJ4SV23Eriv24D/pBfQWK9EmbpyeK
	WPg==
Received: from sj2pr03cu001.outbound.protection.outlook.com (mail-westusazon11012070.outbound.protection.outlook.com [52.101.43.70])
	by mx0a-001ec801.pphosted.com (PPS) with ESMTPS id 4jnn0w6nfj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 11:48:56 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xH6TS8sCYMFwNcpMn2gSr0bVtuMqIJPgUz6Fqw3nPtdtETk1Da21RMUycajcykRTCtPOSuAAXkuCcLjmla6HAIa3kdluMfjOg3Bs74IqBguVpwdkrE5Rl+3/qpKUKMocwiD4VLY9JWTeMbtnCOgERY3mp7sk+SHG7B8aUbGd7mEWQBqQwj8ZJsVeD94HOpFvuxzTZjMcSUJEwmuZBDeQQ6w2hSdUHO9AkG1ZxGSxygCLDSqqBy6cUaDGMpe6oxvT2bspS1C8cVZAcSKCG3VDXvpYk4fqqczZkHHQLrIrjL3vc7RAgy98V48mbREWTfKDpDmdj/JKf2WWHSfDTr3eEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9GlCuMeHeLM1R8rvcNe+zOuY/Pbd5IXFEx0kbIakYzk=;
 b=YyBFHv4Qd7dDPbxKi7xWCHIZtaUUUwADOv+M0XfIudHdzKmjv4yuG6joX/DuScnWmKk5QozbA0TRkuNNK8xiPleW/hEwC5KrpuR43Ek1+0xCXpP/2eR7uRLdzU8GacKvcrADocZDm2NDElgvgwhOLa4NsMtsaCiJPPvZcBd+WqdsXAW/GkK8iADBL5F1ayERgJbxLpGWToIwfI8VO630LnKEJTeIbh/95oUApxEv338bDHXwi8qVoujhnpKiT/Fw+QfWjE0dYpB4cHYB2zlMwpmar/zEv0R6KD9KH85KibPYOZphcGterveM21HCZJ0w8rj0JvHdC45ZMehdsST1Ew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=ametek.com; dmarc=pass action=none header.from=ametek.com;
 dkim=pass header.d=ametek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ametek.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9GlCuMeHeLM1R8rvcNe+zOuY/Pbd5IXFEx0kbIakYzk=;
 b=u1NRjlpLETukxtO1bQYJZvEXsXjk/bVTiMNT4nZnYlTC3+lJvp+8L1s4HUCvZ9za7lnWEYXMzz7rrFty4PAtb1iDBWfR5hzUC06TvBfu1FdzJgGKV8Copf3k1Lh5ZhESFZcI+s1RGUdM5yQpf21XSWzVV8prSAWM+360fyZADOs=
Received: from MN2PR07MB6416.namprd07.prod.outlook.com (2603:10b6:208:118::26)
 by PH0PR07MB10660.namprd07.prod.outlook.com (2603:10b6:510:32e::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 16:48:53 +0000
Received: from MN2PR07MB6416.namprd07.prod.outlook.com
 ([fe80::3a4a:671f:5b70:3986]) by MN2PR07MB6416.namprd07.prod.outlook.com
 ([fe80::3a4a:671f:5b70:3986%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 16:48:52 +0000
From: Renaud Barbier <Renaud.Barbier@ametek.com>
To: Christian Melki <christian.melki@t2data.com>
CC: Barebox List <barebox@lists.infradead.org>
Subject: RE: LS1021A secure boot
Thread-Topic: LS1021A secure boot
Thread-Index: Ad2RSAW6qSF4FabpRmaOFmvtAg3NBwAAbkGAAAgVluA=
Date: Mon, 21 Dec 2026 16:48:52 +0000
Message-ID: <MN2PR07MB6416202FAD3A79937DB24BF9EC592@MN2PR07MB6416.namprd07.prod.outlook.com>
References: <MN2PR07MB6416BA8C79BE2960A2C755A3EC592@MN2PR07MB6416.namprd07.prod.outlook.com>
 <857a8eaf-cb0e-43c2-b208-d2132d36a270@t2data.com>
In-Reply-To: <857a8eaf-cb0e-43c2-b208-d2132d36a270@t2data.com>
Accept-Language: en-GB, en-US
Content-Language: en-GB
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN2PR07MB6416:EE_|PH0PR07MB10660:EE_
x-ms-office365-filtering-correlation-id: 7ef87330-07c6-4898-5280-08df5f824b3d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|38070700021|10067099003|261022105027099003|261022075727099003|261021121427099003|261102123227099003|261026140227099003|261026121527099003|261028144727099003|6133799003|15056099003|56012099006|11063799006|4143699003;
x-microsoft-antispam-message-info: t21abM8P0UVW1oadNqwNv+iok9bAxkOIhN1FjmtTYaIlJL6z2+fxniLqblY5CnOoxQ0oZFgIjQE0/cyAkXAsWJW675nwtV7LQFODcrwOWQM7fdH66R4E8+G1zSmbaRCB58E/R6N3wiqOvPbhXEsRt6d2nXlTSvz1Y40Xj4+KKbMDvRCL6nHhiGeeJbUOfRIPXN5oQ0SFoA4lv8I5oOkTKI1dyfmCR68yd7XALYFQso0n+4I/T2kcP/+HYC6Gx5YDEcMifgsGmnFDNEeh59sh7A5uw062GFsvR/iDlk3wRHiBNTNgerPM05Ui3W4a7IPGed2ZPx1HkTS+5+My+WMtV0aGmKnXyelJFdvoszJjIdtFXkwPfXKkTe215mDWpLXzUo4wykOCM+LqSQ3mJliGA5t4jND/mQHupOk4ibx1fYqI6R51uSD2oSvXuEzS7aC97po3CRizMa5wVfarT7BodiOtvPK2OSG2wsHcgrsnHPCX2FWNEWq8f1862ap/t1VI+7bfufCVeVRXlxcXPo+z4etzWoI4Lbu+vzJ2b6o6gVd2TMCe42e8y0gDDCh4adCGw1u9niYOZq8K9dbgJ05C7KdGRqepf/tUu9WqmZjjDymqqwoUhKr/XrvFE4CuVPT030zDgBFYVoo2A6t2V25S7vZYfHG9zvKDnt0zIm9HhYvBJuer/QUsHXyIfptglgiz7SWpxXDd/n0OLNVvIZ9pjg==
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN2PR07MB6416.namprd07.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(38070700021)(10067099003)(261022105027099003)(261022075727099003)(261021121427099003)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(6133799003)(15056099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?bHA5djhqalQ2MEM1TVEwd1RxM0U3RytqR2habi9FN0RpWHdaamQ1R0lyWkMz?=
 =?utf-8?B?aHNmVUsxV0M1dmVEaUhHc0J1RjQxSmZTUVB0SXJ4a1BpODVaT3dGQlFxYnBq?=
 =?utf-8?B?SWZVK2phMkt4ZHh3VnB5SHRCZ2lDV2toc0JaVmRlNktoU1kzOE9hZERCb2RM?=
 =?utf-8?B?d20rNjZhakNEUWpvN1krWTUralllcFV5a3F2M3liYmNaMURSRDR5VnAwaEow?=
 =?utf-8?B?WDgxQTl2Qjg1c1lvUXhIUXVEQ2lVYlVzT0RTRmlsaVVJSzZkY2pZcEFLUVYy?=
 =?utf-8?B?Ykpkb0xkeFg1RjhTc0VQVW9TYUV4RnhWY1AvclJwMnJRVlNuNG1leUZJcG5m?=
 =?utf-8?B?R2M4aEhaNkhFNkdrKzdzQytyR2tYQ0NsSUZGbjN4L3owYTFqVStCeElOeEM1?=
 =?utf-8?B?NUV4S3ltcVZrOVhwTjBRVkkzTTR4T0t3TUw3dklEZFprckx2NnBJTHc3cEdV?=
 =?utf-8?B?QmpCWXcyOFEyNXVlVHhoQmpwNk83bzNwMUF5RTh5cE1jZG40YTluZHptdk0w?=
 =?utf-8?B?WXpvczkzNHVYTk4zd2JmcGtlY2Q1RUZSQmplL0J3NE9SdGdSS3JJVG1IenpW?=
 =?utf-8?B?aEJIbmljUEduK1EzUk1ZdkRNbmlSYnFKZVBVQkt0NjQvWTBXanpTWndrVDk1?=
 =?utf-8?B?YzIwbG9DWUFzYkxXK01rTXVqMW5YaXMzbDd0K3ROejdWcXp0SStCWkp6QzNr?=
 =?utf-8?B?Q3Fkc2F0Vk1yNjd1Vm9RenJQVWVkV0Y0RTZVdUNFa3R5TW81NnJORjZvOFBQ?=
 =?utf-8?B?dFQxcVNWdStQeHBPdWV3VDZJeDdSSmdmdTRsR0s1cnMwSzZKK1pKZklXZlcv?=
 =?utf-8?B?Z0dGMjNpTi9pRG8xdGtJZ2FDdjZPUFhaZE1hMHFOVmdqMlFXc09rcS9PS090?=
 =?utf-8?B?OGloQnFTNjVnSlY1c0FBVEo2MmpLaVVKczRFczd3YXUrdmt0Y0JNNGxDZGcv?=
 =?utf-8?B?ZEQxTGhSUndSQVVjTWpmcVcrRE1VRXdiZFo2N2tnZzZzaXdPVVVXMDUzUm5B?=
 =?utf-8?B?MUJiZHdwN2M1VE5rVjdOYjdJU2FXZ2E1RGZOY2VZanhwNTNvZE1hU3dmMTVV?=
 =?utf-8?B?WEh6c3BqWlBHc0pWYWtnTlRiUSs1UVdPenZhWlYvWVdyRkFPYnRPQjJtNSt6?=
 =?utf-8?B?YjZkTzhzOUV0a3BLMDZNbW9QVnhXQ1JIQXdrck9zK2phbGVuakRJLzYwa3RD?=
 =?utf-8?B?WUxXaEhBU2pWcjlQUDlMNFNKN2cvRTNJSHo1WjFJNjFuVitreEFFY1ZITWVF?=
 =?utf-8?B?cmN0MmJxUjgyb2w1ZEdFaEozclA5ZWNsQVdwVjNqeVVmQ2JlQ3V0U0o4emwy?=
 =?utf-8?B?SXk5WHcySGRzMmZkZUkvckdINzhKcCtDR0xFb2ZYRWFvbUk1VFNiTStWcW5w?=
 =?utf-8?B?VlU5ODZobkp3ZE5uV1BsZ2R6MjdTdGtPaC9yWndqdjgvcGZqdm1BL3E3UXpG?=
 =?utf-8?B?cHlvZ2ZTQ2EzZFVrcGYwWEk2MEMycjJJZytQOTRJQVdLL2d5RTlGVC81cGV3?=
 =?utf-8?B?MDNPN0pTZzVnUVJtZDVxTFNQYnphdFYyb0tmS3dzRUZUejJMNUZQcnRKelFH?=
 =?utf-8?B?eXE5UGlxNUkxQ3dNRXJzL3dtckZsWU1hS0pjQU80WUtkdTNqdmQ3TEpyczRG?=
 =?utf-8?B?SnAxTXhOYmFRdng0T2xzWUJxV2lwMTNuUlRvcUpIa21WZ1RqZFJTTFhSQmQ2?=
 =?utf-8?B?bVIvVjY4R0lJeGNvRE43SXBvUXQ1a25ZaW1kMW9VWCtpRHkyNjl6UHdSWm5M?=
 =?utf-8?B?T1JkRGVWRFNlN2ViSEt4YytMbWdsSitzZVFjdndLclNkY2NQRk01dlpDOTd4?=
 =?utf-8?B?Q3pYUTNJMTZraEt4djg1YVZSN0hOeVozdzJ1K2NZbHhPL1NHb1FlVXl3MzRh?=
 =?utf-8?B?d3Z2ejJnZm4vRjg5bjFwKzVuSVdTc3JyYXo4aFBDTTJGa2VQZWk2OWw5TW5L?=
 =?utf-8?B?eHI4cVBIeUZzSUI4TDVGanFWUTZZRjNxTjdRaTJCNkVkelJyTWJ0a3MyZnpo?=
 =?utf-8?B?dWNGbTR0QWpJTEpKUGxEK3psenZnWHMxa2RJOThyY25xS2VCSzRjSVpIVlJv?=
 =?utf-8?B?M2crYi9jL0pFMkNPQTEvSHZkQW56RWpGUEc4OVlrdC9pbmNoUlBMbEh1NTBr?=
 =?utf-8?B?SzVpSys5QTBsbkovdWtGMzVreXJuemp2QVpjT0FNYXp4Y3hWMnRpdTZML2h5?=
 =?utf-8?B?djNVekxCS3F3UTlSTmQ4d2lsOHgyV3FQMW9GVU1ZZXpqSTVaMGRLcGJjV1RR?=
 =?utf-8?B?YjBYRUdZdDBzWjRXSUw4Z3gvUU5OS3hRUWl6Y0EzdmV3NGlYVndwa1JKVXc0?=
 =?utf-8?B?TDdQenNZSHZhMzN5dEhRdmtwaldYMlZnak9BZzdzV1RoRXg0UFVuZz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: nVtP5wJFpzmAPaxIyKr2dwAs6r1sNOHQxhOyfPvgjUWSwqVe1JbJeuucZnsddVDPfhBNeSe/wXdA9H37wrP8zst6zjmqJB4G6o+Cji2wc7nySzHehps8NNnrddvoWA0r02QoG5HTxbdO5oNKqW9jLS77FTbUyCQtXniAt2qKru8uXKIypNm8oqDCcpnS5Ezlqk1znAu08ZquQ6nCjEhFOy5zORPhl5h1AU3AnAueAjKUNV4NEHXuyvV0A4Muwf/QkZgbAADSntucZZe3AC3GSeHLtgVa3Iol8fWMTSYmpgu6XCRRlIGaXhzVwipeO/VgeWqx7mcQcW8og2vJXZdprg==
X-OriginatorOrg: ametek.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN2PR07MB6416.namprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7ef87330-07c6-4898-5280-08df5f824b3d
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 16:48:52.2477
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 31a88536-e2ab-44b5-837e-5110158247ab
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: eIaVle9TFv1FVP7c//jKGMKWlEvydj0Q5TVO7swl+Skbm1sJHyeO+1DBeLG1KBUYRUCyCIOFj9/cAlVlBDAMfLMnKH1snrDFLUWkTK9V8SY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR07MB10660
X-Proofpoint-GUID: 54FByjN7W2aUPjrNSfvrxsHy-Sp3ZZWV
X-Proofpoint-ORIG-GUID: 54FByjN7W2aUPjrNSfvrxsHy-Sp3ZZWV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MCBTYWx0ZWRfX0bXvkpjgwVli
 4ua4CMxKHgDArTZ7hN5D2fgHEicYu/qs3zgiOpJXViX1oEQHEwVqUL+jOtNsStU60RiGNsfnyBN
 eqd24KM05x9OkgkJwihdZKkwB36CpeqXeJ7NoX7nrzG8VFmv3U4MIv89gg/DyOhcwdFsEpRfjuc
 SA0mZSbKk2bhUwh4nVjRdJ2a7Kf/NogMDQk0SSgh42U+qeLAw7k2I0RuJdnneEuMEbSlNLtcrzc
 /s8fY331/STvGHD8o2Q+/BjWe5et5iLvqGyD2Is7kk7thjlJFiI7/QXqyt8M1xNMikvmt0MGws2
 KhfiDOZYBj10yYoJvx+GhQIw5YPkqk6FJ2naHdnQKFjoofVOXkzhHAZaUa5yjssHIFYPi5U2YHn
 M4uKLZkVdayjPQ+UvmcWHnktK2U0xCCUiZujrwTKAQM1cuUjUbseHagM92fZgQSzqwfLux2FF2V
 Jsp32ptO0fxC2RdGf8g==
X-Authority-Analysis: v=2.4 cv=AJyGYWdL c=1 sm=1 tr=0 ts=6b295878 cx=c_pps
 a=ZSURWCn5gGbtcgq6UapGWQ==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=m3P6IW4lH-wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=nxKGlp_yvOrowMGCFGNG:22 a=rlAm-rynIqtlprnVPWRb:22 a=oxFPtraXAAAA:8
 a=LpXnpPx8AAAA:8 a=JfrnYn6hAAAA:8 a=wlw-Fm2o0OFKyRZSsiQA:9 a=QEXdDO2ut3YA:10
 a=zqNK5JqhPtJJ0hl7pSa2:22 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MCBTYWx0ZWRfX2eOA65zL3csI
 3gPQWu5+ODZdnDa2FhMP+x5+PawtCMc8m/4cUIl3qPdPOhU/qjf9KNttHSX9J5ztY3HsG98+LRH
 4q0A+lQLBMLvYVHHaaa6Uv9/2QQNa3o=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1011 impostorscore=0 adultscore=0 phishscore=0
 spamscore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210040
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_084857_650752_7DCA68BD 
X-CRM114-Status: GOOD (  19.36  )
X-Spam-Score: -2.8 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Well, I am wondering how to layout barebox as there is now
    an extra header (CSF). Currently, barebox is: 0x00000 RCW+PBI+PBL 0x20000
    barebox load I assume all of the above will be signed as one blob and in
   this case the CSF will have to be located after the barebox load. The RCW
   SCRATCHRW1 pointing to the RCW. 
 
 Content analysis details:   (-2.8 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 T_SPF_TEMPERROR        SPF: test of record failed (temperror)
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
 -0.7 RCVD_IN_DNSWL_LOW      RBL: Sender listed at https://www.dnswl.org/, low
                             trust
                             [148.163.144.146 listed in list.dnswl.org]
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
X-Rspamd-Queue-Id: A8224205CB2
X-Spamd-Result: default: False [-11.88 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-2.97)[99.86%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[microsoft.com:s=arcselector10001:i=1];
	MIME_BASE64_TEXT_BOGUS(1.00)[];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[ametek.com,reject];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,ametek.com:s=pphost,ametek.com:s=selector1];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	MIME_BASE64_TEXT(0.10)[];
	RCVD_IN_DNSWL_LOW(-0.10)[148.163.144.146:received];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RCPT_COUNT_TWO(0.00)[2];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	FORGED_RECIPIENTS(0.00)[m:christian.melki@t2data.com,m:barebox@lists.infradead.org,s:lore@pengutronix.de];
	MIME_TRACE(0.00)[0:+];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FORGED_SENDER(0.00)[Renaud.Barbier@ametek.com,barebox-bounces@lists.infradead.org];
	FROM_NEQ_ENVFROM(0.00)[Renaud.Barbier@ametek.com,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	TO_DN_ALL(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	RCVD_COUNT_FIVE(0.00)[6];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_RECIPIENTS_FORWARDING(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_TLS_LAST(0.00)[];
	MISSING_XM_UA(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,ametek.com:+];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	FORGED_SENDER_FORWARDING(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[52.101.43.70:received];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: stiwkece13iyucwgfbgupikfug8t1aqy

V2VsbCwgSSBhbSB3b25kZXJpbmcgaG93IHRvIGxheW91dCBiYXJlYm94IGFzIHRoZXJlIGlzIG5v
dyBhbiBleHRyYSBoZWFkZXIgKENTRikuDQoNCkN1cnJlbnRseSwgYmFyZWJveCBpczoNCjB4MDAw
MDAJUkNXK1BCSStQQkwNCjB4MjAwMDAJYmFyZWJveCBsb2FkDQoNCkkgYXNzdW1lIGFsbCBvZiB0
aGUgYWJvdmUgd2lsbCBiZSBzaWduZWQgYXMgb25lIGJsb2IgYW5kIGluIHRoaXMgY2FzZSB0aGUg
Q1NGIHdpbGwgaGF2ZSB0byBiZSBsb2NhdGVkIGFmdGVyIHRoZSBiYXJlYm94IGxvYWQuIFRoZSBS
Q1cgU0NSQVRDSFJXMSBwb2ludGluZyB0byB0aGUgUkNXLg0KDQo+IC0tLS0tT3JpZ2luYWwgTWVz
c2FnZS0tLS0tDQo+IEZyb206IENocmlzdGlhbiBNZWxraSA8Y2hyaXN0aWFuLm1lbGtpQHQyZGF0
YS5jb20+DQo+IFNlbnQ6IDIxIERlY2VtYmVyIDIwMjYgMTI6NTANCj4gVG86IFJlbmF1ZCBCYXJi
aWVyIDxSZW5hdWQuQmFyYmllckBhbWV0ZWsuY29tPg0KPiBDYzogQmFyZWJveCBMaXN0IDxiYXJl
Ym94QGxpc3RzLmluZnJhZGVhZC5vcmc+DQo+IFN1YmplY3Q6IFJlOiBMUzEwMjFBIHNlY3VyZSBi
b290DQo+IA0KPiAqKipOT1RJQ0UqKiogVGhpcyBjYW1lIGZyb20gYW4gZXh0ZXJuYWwgc291cmNl
LiBVc2UgY2F1dGlvbiB3aGVuIHJlcGx5aW5nLA0KPiBjbGlja2luZyBsaW5rcywgb3Igb3Blbmlu
ZyBhdHRhY2htZW50cy4NCj4gDQo+IEhlbGxvIFJlbmF1ZC4NCj4gDQo+IE5vdCBzdXJlIEkgdW5k
ZXJzdGFuZC4NCj4gVGhlIENQVSBkb2Vzbid0IHVzdWFsbHkgY2FyZSBtdWNoIHdoYXQgdGhlIGFw
cGxpY2F0aW9uIHRoaW5rcyBhYm91dCBzZWN1cmUNCj4gYm9vdD8NCj4gSXNuJ3QgdGhlIExTIGZh
bWlseSBqdXN0IGEgbm9ybWFsIFBQQyBRb3JJUSB3aXRoIGFuIEFSTSBpbnN0ZWFkPw0KPiBUcml2
aWFsIHNlY3VyZSBib290IGlzIGp1c3Qgd3JpdGUgeW91ciBjb25maWd1cmF0aW9uIGFuZCBwdWJr
ZXkgaGFzaGVzIGluIE9UUA0KPiBhbmQgc2lnbiB0aGUgYmluYXJ5IGFuZCBvZmYgeW91IGdvLg0K
PiBJIGhhdmVuJ3QgbG9va2VkIGludG8gdGhlIExTLWZhbWlseSwgYnV0IHN1c3BlY3QgaXQncyBw
cmV0dHkgbXVjaCB0aGUgb2xkDQo+IEZyZWVzY2FsZSBzdHVmZiB3aXRoIGEgYml0IG9mIHJld29y
az8NCj4gVGhhdCAib2xkIiBzZWN1cmUgYm9vdCBpcyBwcmV0dHkgc3RyYWlnaHQgZm9yd2FyZC4N
Cj4gDQo+IFJlZ2FyZHMsDQo+IENocmlzdGlhbg0KPiANCj4gT24gMTIvMjEvMjYgMTozOSBQTSwg
UmVuYXVkIEJhcmJpZXIgd3JvdGU6DQo+ID4gV2UgYXJlIGxvb2tpbmcgaW50byB1c2luZyBzZWN1
cmUgYm9vdCBvbiB0aGUgTFMxMDIxQS4NCj4gPiBXaGF0IGlzIHByZXNlbnQvbm90IHByZXNlbnQg
aW4gYmFyZWJveCB0aGF0IGNvdWxkIGFsbG93IHRoZSB1c2Ugb2Ygc2VjdXJlDQo+IGJvb3Qgb24g
dGhlIExTMTAyMUE/DQo+ID4NCj4gPiBDaGVlcnMsDQo+ID4NCj4gPiBSZW5hdWQgQmFyYmllcg0K
PiA+IFNvZnR3YXJlIEVuZ2luZWVyDQo+ID4gcmVuYXVkLmJhcmJpZXJAYW1ldGVrLmNvbQ0KPiA+
DQo+ID4NCj4gPg0KPiA+IEFiYWNvIFN5c3RlbXMgfCBBTUVURUsNCj4gPiBBYmFjbyBTeXN0ZW1z
IEx0ZCwgcmVnaXN0ZXJlZCBpbiBFbmdsYW5kIGFuZCBXYWxlcyAoMDIxNTE1MTYpIGF0IDIgTmV3
DQo+IFN0YXIgUm9hZCwgTGVpY2VzdGVyLCBMZWljZXN0ZXJzaGlyZSwgTEU0IDlKRCwgVUsuDQo+
ID4gVkFUIFJlZyBObyBHQiA5MjcgNTU5IDE4OQ0KPiA+DQo+ID4NCj4gPg0KPiA+DQoNCg==


