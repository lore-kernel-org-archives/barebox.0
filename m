Delivery-date: Fri, 11 Dec 2026 18:33:41 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xc4V2-000wR4-2r
	for lore@lore.pengutronix.de;
	Fri, 11 Dec 2026 18:33:41 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 1AA3220128A
	for <lore@pengutronix.de>; Fri, 11 Dec 2026 18:33:36 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=Wk3YMrAL;
	dkim=pass header.d=ametek.com header.s=pphost header.b=jWfKUjL2;
	dkim=pass header.d=ametek.com header.s=selector1 header.b=UnB6aUDb;
	dmarc=pass (policy=reject) header.from=ametek.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797010416;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=wo4aGkEbzXVChAks+OQh8cZGyJfe16oLKcTv8EFLgD4=;
	b=JSYFuV7YG7z7u/slbJZbMJ3xVWLOoCY/BordysJbTl263GkhEU78QIw0FbXFYbNQln+TqU
	kubS3TGSdRx/h0BEqrHuAhA9UWiTPYa2m5HBPpsNtksUtL/rAalcvJsAdJI2Kxa3p7iCW0
	k55i6qjE3FaPRp2u2CpUkxizQL/UgRWObIceGk8cBjaoti5jjvaVQFx3MdAjNG7IPJR1hU
	hP5UCTDhcdclCn7iWJEXQDpfCwT9PjqbFt7+JKSw522sKtDEmaOhkJBK99N3xSDLZj3Vxy
	qYe49AuWzK9G2PYv0/VOSL9i6kF1h+M2UfQb7aFuQ4LdeLGBzeP3DWUIrwH/Uw==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=Wk3YMrAL;
	dkim=pass header.d=ametek.com header.s=pphost header.b=jWfKUjL2;
	dkim=pass header.d=ametek.com header.s=selector1 header.b=UnB6aUDb;
	dmarc=pass (policy=reject) header.from=ametek.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797010416; a=rsa-sha256;
	cv=pass;
	b=cJZDnn8FH9Lg20B/m5ehfF4ZYOElmCCcjzx69TzBsPbgOMkJJhimjo7sL2RiYDcXfCS9dv
	GVoPggyVo9h/uVEpUi/7w2mm06JJwwSM0S1KU9WwzsPL08HleAslgWSJO5I1RRBUH6to1w
	l67Wkb9/k5lsBqkSZoS/LpgHgOwkmpPveGV84Kb6COTZEUQ48WiaSRwWm908QGb0Ys+FWo
	feXHIRQAFY7/rxFmTgfibIKJcZ7ujxztb4Ra+XLEWB8edTtAYNwCNyubseraQtkqaHlr+r
	6HYtl9lXp8a3JRxiGyCpj7MHRyrxWGOriT+RiziFc2B0dh0AC6vfEUcqnPp4PA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wo4aGkEbzXVChAks+OQh8cZGyJfe16oLKcTv8EFLgD4=; b=Wk3YMrALJev4EKUOw23ZUnAv3B
	/Hxq1R/q66ayQJXrOvAQcQkeCeW5zDwHlxw9KgSb82t6bosFQA3Dx7PYq1CxSN4LL+TFWgHMcmqvl
	eWKujVVhtxikGOjZusWs6AG8nvPMVJZIQK65axEDaLYo2NfTM1q6vSSyGl1Z116JairFgg2qfix2I
	UD9BSg5y7K4wqdN4WzDQKzTkH53YoFrM/SPqkkkBvr+11+eIjbziOLMMiaANyUOe+tqE1Z+Qu6xxp
	zHIAwqlhUIXLzyeD0zlfOMmkKmWQmxQ+UVBlfTJ+H7s98lNsn8835lv9oSP2m/a5+sq2dh2k+wirO
	x6oHLdeA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4Tf-00000001TdA-1mo5;
	Fri, 11 Dec 2026 17:32:15 +0000
Received: from mx0a-001ec801.pphosted.com ([148.163.144.146])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4Tc-00000001TcE-44tl
	for barebox@lists.infradead.org;
	Fri, 11 Dec 2026 17:32:14 +0000
Received: from pps.filterd (m0163884.ppops.net [127.0.0.1])
	by mx0a-001ec801.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGxoAl2085948;
	Fri, 11 Dec 2026 12:32:11 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ametek.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pphost; bh=wo4
	aGkEbzXVChAks+OQh8cZGyJfe16oLKcTv8EFLgD4=; b=jWfKUjL2vGUxIwCx4YQ
	IS8mYxZ9Sb3Duo18BpBSYcggFapocsoy2RrXYLJ2YSWyCuaLysMNHpN9PeIcjgC3
	MUrdwXDlfSssJ8oGgVAD4GxiAPP16YSHw1Uu9ecF/BUzlJwCe4eXX9mR8y9G9AOe
	nnjD1P6gcDGdFWXO67Fn1cj6s9B9a37AQQPQOF/5RowV3L2oGuPgZgkZ65x7aWrr
	NXGY3S6dfaVxfa3tBCblO4jfmbw4qXn2EZA/T6wCXpdwrA4sYMne+vIUreEXK3Vu
	VYOhuZpk8hMhXQmnVYLK+rgOpz2YsYwmUQNRO8z8dBqizWPXR5aZ7WjI24pplDCC
	jPw==
Received: from byapr05cu005.outbound.protection.outlook.com (mail-westusazon11010031.outbound.protection.outlook.com [52.101.85.31])
	by mx0a-001ec801.pphosted.com (PPS) with ESMTPS id 4jfy4pdns8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 12:32:10 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qXmCEE2UbKNSn2JjBTPCxdQu3QPKhWNzvA3851E7fbFWewOPp72YxPBTGzXMe8OsxNNTTyvYjbL+M4ADE4ocZ7KP+QtG2hwwEYaeCBUchCbpSkiEpGhnmh3adS953v9RcanE/KRpg8yDdE25HFRjVoH7yOKoUEeS0kjYEtDNKAg+TMfuzUsSDLh9C2N7hUIaBT9y1ky60r1zbwloW8lCOOr6jFdN3RbKauG2a8SINqfJzVboIrxkRafdupLnznyFwa0azfUXXufVwiuHMlxc4DohoY+Z65NyeD5FXt6J7SgfycOpDuRleV1hAmX4V5DnRZGJRiGiV9aLm+SOBJ80Fw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wo4aGkEbzXVChAks+OQh8cZGyJfe16oLKcTv8EFLgD4=;
 b=WZoDNPX2bRpLw5KXPMYs3aTKChy4oD3cNo7mIGajuWlRYCcKXBSlh1e6g/zXZMi2VN2XlyGizJ4EHl1Hi4zc1Jvb1JLvMxnVEfDWMJ2ttwoCmAMw6rgOLB5ESbDfXfO/SeKZ5/7m9Hww59qxlmM7E7gUK5llC2+6++JTzVeekexqpA8u576DLPHdLd4GewV8UmATAcEAfMcZDlx8G9MSXHZMD8f0wtxZigPBludnvo1JFMR8SwD+dtg9Jz3k6RdIvD2Yxg0hLXB8QkfZ2ed8gP/VCg5akyE17hU7UPj0t6L/cRMBMlCdMSHhGg6afL8vuabLG5xQnLr/pFsB6wcDpA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=ametek.com; dmarc=pass action=none header.from=ametek.com;
 dkim=pass header.d=ametek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ametek.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wo4aGkEbzXVChAks+OQh8cZGyJfe16oLKcTv8EFLgD4=;
 b=UnB6aUDb+4TH2nnR8DkW1NL2VtFlrRkupU92OBtNvHgAgKFMlSvgNgLQdaaH6s5xPEbDnouc27cIqUTHI6SVTyZXsu0R2qgFQp6x+hLUYICFdclDBTKrXCNJAEffCQitzr9V9PthJT/LdQTLc23qz3jcK7l+jM9mlMEyOCTqXZg=
Received: from MN2PR07MB6416.namprd07.prod.outlook.com (2603:10b6:208:118::26)
 by MN2PR07MB7309.namprd07.prod.outlook.com (2603:10b6:208:199::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 17:32:06 +0000
Received: from MN2PR07MB6416.namprd07.prod.outlook.com
 ([fe80::3a4a:671f:5b70:3986]) by MN2PR07MB6416.namprd07.prod.outlook.com
 ([fe80::3a4a:671f:5b70:3986%5]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 17:32:06 +0000
From: Renaud Barbier <Renaud.Barbier@ametek.com>
To: Ahmad Fatoum <a.fatoum@pengutronix.de>,
        Barebox List
	<barebox@lists.infradead.org>
Subject: RE: barebox: 2026.11 on ls1026A baesed board failing
Thread-Topic: barebox: 2026.11 on ls1026A baesed board failing
Thread-Index: Ad2H2FGTURlTX2PnTZCV1ToEMMIkzQBtUrsAAAHFYrA=
Date: Fri, 11 Dec 2026 17:32:06 +0000
Message-ID: <MN2PR07MB64163B779B5163750D27E6C2EC532@MN2PR07MB6416.namprd07.prod.outlook.com>
References: <MN2PR07MB64165327AE77229B58AB49A9EC552@MN2PR07MB6416.namprd07.prod.outlook.com>
 <23fad1ab-a62a-471f-81c0-6619dd8c72ad@pengutronix.de>
In-Reply-To: <23fad1ab-a62a-471f-81c0-6619dd8c72ad@pengutronix.de>
Accept-Language: en-GB, en-US
Content-Language: en-GB
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN2PR07MB6416:EE_|MN2PR07MB7309:EE_
x-ms-office365-filtering-correlation-id: 4fd6fb26-4ccd-42c8-073b-08df57acad44
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|376014|366016|1800799024|18002099003|22082099003|260925022911599003|261026121527099003|261026130827099003|10067099003|38070700021|260925021311599003|261026135527099003|56012099006|261026140227099003|261028144727099003|261022105027099003|261102123227099003|261022115727099003|261022113327099003|261022075727099003|261021123027099003|261021130227099003|261021133027099003|261009223027099003|261021135927099003|11063799006|4143699003|261021121427099003|4133799003;
x-microsoft-antispam-message-info: e+5FM1m8jBmxKf8a2fiBZFNKfHkvxmVd91z+l9HOS24gbClDbF8epzL7gyb7I2ZlLzyIuxWP9whqe/+jg4fBSGCjGznF2LNy1B46xUduuDQjcHCVtOzoaHfPnE6I+1ZXT9Nv/5ebpfbl8BDP6sKhfFmLHIM7rD81gfoSiqXEpQnZ30XpMyNZvTXPirkBNGMPPiV60vLasUHaOViw4o2EKTfWt0PaoP1Cw09ZEHLzZqKgl3whOFTxymazd+0KvkJjzZaumF7KULf7tVj9FgFi0a0ysabEUuDDN55RGnUVUd1wiA76JsQ+vwl8HxShbsOUrYxg/ctuxn/laWxRxfQqBD5sN7BiF0FBvbkcDLw1Jk//LaOMun9KKQK/bIIRFqASQvUmqz2e9gtkyR4vZTqkzCTg68Ok+FDdyBIdg6XghUUIF7ZpE/sl9J2dlU8EleYTw+ySZofJtp+y02OjUuJKXOdIuX0QpnRXnbLYRGzdsnLKoqHhTTIdq+VlKzbjv7wT5BnWdSkz3qz/bHzo3hGbpfLbweEuh5leVL5kfKMv6cpjawIc5oIdCxw1qHfA6PfoCFRCBFsw5cd5PwN6OEwHCclmNM5ciXE/ONayfIrnX77DujasxK19vfa+G4Y9Wj/cwFzwU8DV5eU+Qhgn64QrEhcO/7t1oBk4ooVCJxuUgrg=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN2PR07MB6416.namprd07.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(18002099003)(22082099003)(260925022911599003)(261026121527099003)(261026130827099003)(10067099003)(38070700021)(260925021311599003)(261026135527099003)(56012099006)(261026140227099003)(261028144727099003)(261022105027099003)(261102123227099003)(261022115727099003)(261022113327099003)(261022075727099003)(261021123027099003)(261021130227099003)(261021133027099003)(261009223027099003)(261021135927099003)(11063799006)(4143699003)(261021121427099003)(4133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?R2VDYWFrTTI2NXV6QUd1NFpNZmVUQ3dHWHRadWRVa1p2Q25SSU8yVUtNeXNI?=
 =?utf-8?B?aHNpUS90amtwK1NtQkVHMnhhbitkZ0piMWZOS1VIUzMxREFqYXJYZHNlWFRY?=
 =?utf-8?B?aE9TTW1GaEhXT0FOWXczeFhmY3NHSFFHVzIyckJEMkFwaVZkUzNhcVRmY3N5?=
 =?utf-8?B?TWx4NUpOTkpMTStVNHgwUitPNk5nSmpud2JTVkxUS3BseVd5cTVDT0o4SEhi?=
 =?utf-8?B?NUd6aGZpYmVKek4vbWJsK2hlLzdvcFIzcVRLVmw0aWVlK0JSWHNoNXhqb05r?=
 =?utf-8?B?dFNFSldpcG4wbCttVkNMeklLUjJZWnE4U0NZUStQZG9tWmorKzJNUUo2ZnFB?=
 =?utf-8?B?NHl3ZVhVZ2RCeG83R3VqUVk2MWxKazNRQ25oRnprM1FWUHBGRVBTd3ljRExq?=
 =?utf-8?B?TzZCcGhRazN3Y2VuVnlyNUxvamlIdnVIQWRETENGcWl0cnVlQzNvZWV6YmVO?=
 =?utf-8?B?ZkRjWUlNcTNxbUFnd1Q4UzIyR2twL0RnRVp4Ulh5eTBQRWdwRlJOaGppWFhT?=
 =?utf-8?B?VitjSW90RTk4ak9VeFRId1JnS2VzaEpCVUtNV1VpL3Fnb3MzdldRY20zQndx?=
 =?utf-8?B?VFZIVFE5aGRQSEdLNkExK2VRVmF1S2xmNmw0RzhnbTBtMnRiMXJaT2dXWWtk?=
 =?utf-8?B?S3BsY1p1eC90eE5TZSsvb1hYTmJ3M3phRjBudCsrckxBVStZUi9VZXI2Zzgx?=
 =?utf-8?B?cStLcXYrK0pETlI4dGRjaUY2ZTVCVkJHdCtES080Uml2UDZrN05xSGZnZFM4?=
 =?utf-8?B?OEdvbnNYV2ZwSHIzNDlNczc1MGVaRTJKWlNDZmxuTURKdVZnMUhBNmFqWnhT?=
 =?utf-8?B?ZzBRdWF1WkxoczBwa25KL3h1SHhjVDJOajBYOEx3cGxmNlNGMEF3emowMlI1?=
 =?utf-8?B?SncvL082VXZSWXNrVjdTeGNBa3ZsT1NtelFQcW84RlgwNUwwSndsVFhBNEF6?=
 =?utf-8?B?T3pobm9VRFdrY0l1Uit2aHV0Qy9TT1E2bkdWQ1MraHVHcjY5czZiOCsrRTY0?=
 =?utf-8?B?SDcyeGJoQmFsalE5NURIZzhiaWZOcmxnNU1GNWN1ckd2Tkx3WHZqRGdIU3JL?=
 =?utf-8?B?eEpwVDlqTmhRcnJSYm84U0pCMFdnUlV4Y3Z0NVdRUFBhL2J4VTBSUk5uN0Rm?=
 =?utf-8?B?MkQwc2lHb3JoUXY2MEtIMmkrMnVHWWxhZmZLZStpRmYwcG94Nno5R2Z2NGc2?=
 =?utf-8?B?aCtCcGlsNjYzMlFEcVRSQW0wNDJjdEs3RXQ5eVMvZzBuYTVpRmhUS0QxQmtF?=
 =?utf-8?B?OThCTGZEc0o0c0NxRGorbE44ZjV2K0xrWTFJSW9pYm5UdnhqWWUreHJiMUdD?=
 =?utf-8?B?OU01TC9TTmZheStKUXRSQ3piSkd3RTRlZXQrS0ZnMWVTMTc5NVlOMStnUWgw?=
 =?utf-8?B?cU9EUzhCNTZSOXVDbk9DVkJvWXZuRHRpampLMFVQamxOOVdZdExPbkU3TXlv?=
 =?utf-8?B?cXp3b1NYWGowWDFJcXRRWHVlOUhjd3JMQitYOU54clZVVStPam81WmJ2WHFm?=
 =?utf-8?B?UXlWZnBSY2JXSVdBK1hpM1ZmRFMydm5ZVDUvZlNKZktKTXp3WHRUb1RLekwz?=
 =?utf-8?B?NXZWdkw2eit2eVViLzl4YWJ6RnFXZnkvazNxY3o2UFg1ZzdleWhMUjJlY1lL?=
 =?utf-8?B?Z0ZrMDNLUWtQSDRZZGdZV09XK0NaWnBHZVh4bWlRSEFGZ1pLSUJSWEtXUUlG?=
 =?utf-8?B?SnpRZnM4TW5mNUhFbEVmQmJLdm00WE9xYjAxcVVZOGgyK3ZTeitiK1ZhU2FV?=
 =?utf-8?B?eEVMYnVSd1VoZ3h5bGkwMHNtQXBzOTZZQnZiYTdHSWNhb20yOVBGVHMwRksx?=
 =?utf-8?B?TEhGRUJjajFXWXdFVmdlSkNjd3EzMzJ2VkxmRzNzTis2OXFIK0J2cEIzQ2J2?=
 =?utf-8?B?N0toekY5cnBhZG50aEtSTmswblVIc3pPRTZ2QVhkQ3FpbnZiYm04cnhlN1g5?=
 =?utf-8?B?V2plbWNiOExzQldhT3B6cHRNaGhETEQvMi9jSzNDWEw3VlZrRFAwWWkyZGw5?=
 =?utf-8?B?cDMxb0w4ODlIcGF5ZFVsdEtjZFpDZkNKSVlaWkxCcVVGNlUzSnNESTI5TWlr?=
 =?utf-8?B?Q2RQOWRod3ZUdnZkbDdJMUMzSkF4b1krWHBqMFV2MCt3dmZXMEhyalhhVG5T?=
 =?utf-8?B?UW1xbDA0YWJJR3hBLzZPQTVXZXhWY29EWFpFQ1B2R0wwOUtxZFRzSHZNNmtu?=
 =?utf-8?B?VVZYWDBOTDdRdjNmQmdMZ01UdDVpU1JuZmRwM0VBUUNoZ2Z4aHlFOWNaQ3U0?=
 =?utf-8?B?azFaM0VTL3hkaXhJczV4THdrRURudVhWZ25QNHg0aENINnVFK0VCZEo1YXVN?=
 =?utf-8?B?RGNCVlQzWUxXNk1PTllVMndJWnpwODc2cjFKTXUwVFVuejVXVlFCUT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: MWxCuH/IjJi4E/AkoG2lfG0uUkB9CBNZkmKopVHeLtwgsH1wp5+3jFg7bfjHsZ3SG+JRz3LMAKUnyfVaE8YEmfHb1+wInUtZeLbMM4MHl2bFShDYm138WsoDhQxvLAMybLn6HgX2qsWAtZwzmqL3hwlMWpyd2cyHhFSz7+5h/cY4Kx5h8wGLtOhfaG6AKWU/QP/82x2hoKSvraoVnWxyjIsoiTpIcFUWtQ3CM3DMoE2h+0UExnA854HYk7CWTY8MB6QaPebNqHuKDoqPnVQl0dmG5Z7aNJ8V4zTIe6Ct2CLSOjJrXxulAtKos6qOZpFMuxSsHNERw0qMc9ruKzyIRw==
X-OriginatorOrg: ametek.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN2PR07MB6416.namprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4fd6fb26-4ccd-42c8-073b-08df57acad44
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 17:32:06.2519
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 31a88536-e2ab-44b5-837e-5110158247ab
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: mw5l936Abyo1A2DvMfSQU9EVqtBixfHRpOZWsLAxNw0vpkQ+0RYndEU8bdiJl+PKjilzqLLqC0EYmDwhKNaCHfGBuSz9oyT01Xo8Zs0/FgE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR07MB7309
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2OSBTYWx0ZWRfXwC3PYuDATeb9
 JhARgchZJNOUZBc24NGn9q9QF+AWdrjX7E80Lnj7IawObPo3QddV+ogKT3JYqObzO9412i+cX+M
 Hs/HQz+z4End4W7tHLk5qi8w7g6hvIg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2OSBTYWx0ZWRfXyJhHbh1iwks0
 g3FK4TXf0KxBaqPdoTiPwv39XIce00UFugRCNL5MgOfv4fijDLHKDlC6C8W1sDaJHPVlQKBvo4M
 dFyCnDb97vVdUjuHAhMMsR2h9muwqbqT7Ytw4/Scxu39H1qh5Uhl9TCMNe4mtKLj2yAMPAgNG2I
 efkqSiMjv6pG69c3OvhbMhh3aFFaW8A2lbhzpxJM7ji8wef7EcqVO22BYRNWSWuuWYgTUAwno51
 VEimsxa5vYGACJZd96Ef9zRG0N7FLyeyUuisU8f3D4Ln7Tr+LWXOogYe5GAvcZMWjPtL8YRwIR1
 JTyrDbbykFJHwQdIxXXXZY4oUw72jSWNTRZ+YS6RQCHO02ffinbjniynskYo+2kXahlQk5dpA6v
 K5RHaPPCShInysLGZTd77y3yYPaAVZXmbk6Nyvn6Za/O6WndTXL1o5sVxOnN4UoBslH1ooYcp4I
 DSY0oeW60QWoNy8mjGA==
X-Authority-Analysis: v=2.4 cv=EZNd0/mC c=1 sm=1 tr=0 ts=6b1c339a cx=c_pps
 a=mGKQszq4vdWEHw2ByKFqMg==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=m3P6IW4lH-wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=nxKGlp_yvOrowMGCFGNG:22 a=UmU36L3flJO2J9_xgPQD:22 a=uherdBYGAAAA:8
 a=bGNZPXyTAAAA:8 a=LpXnpPx8AAAA:8 a=JfrnYn6hAAAA:8 a=O8Nrmy0u_AyzvtoZcEQA:9
 a=QEXdDO2ut3YA:10 a=yL4RfsBhuEsimFDS2qtJ:22 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-ORIG-GUID: YWrYLX0t-Gf15dy55yvsbL79l1Axqeim
X-Proofpoint-GUID: YWrYLX0t-Gf15dy55yvsbL79l1Axqeim
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0 adultscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110069
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_093213_036717_0BAFA029 
X-CRM114-Status: GOOD (  22.81  )
X-Spam-Score: -2.8 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Indeed, we use a LS1026A on which we have run barebox since
    2022.09 The only message I see: hash mismatch, refusing to decompress I will
    not be able to the enable more messages for a while as I need to restore
   the gear that allowed me to program the boot flash. I will provide you the
    information as soon as I can. 
 
 Content analysis details:   (-2.8 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 URIBL_BLOCKED          ADMINISTRATOR NOTICE: The query to URIBL was blocked.
                             See
                             http://wiki.apache.org/spamassassin/DnsBlocklists#dnsbl-block
                              for more information.
                             [URI: ametek.com]
                             [URI: urldefense.com]
                             [URI: pengutronix.de]
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
  0.0 T_SPF_TEMPERROR        SPF: test of record failed (temperror)
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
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
X-Rspamd-Queue-Id: 1AA3220128A
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-11.91 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[microsoft.com:s=arcselector10001:i=1];
	MIME_BASE64_TEXT_BOGUS(1.00)[];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[ametek.com,reject];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,ametek.com:s=pphost,ametek.com:s=selector1];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	MIME_BASE64_TEXT(0.10)[];
	RCVD_IN_DNSWL_LOW(-0.10)[148.163.144.146:received];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	FROM_NEQ_ENVFROM(0.00)[Renaud.Barbier@ametek.com,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	FORGED_SENDER(0.00)[Renaud.Barbier@ametek.com,barebox-bounces@lists.infradead.org];
	TO_DN_ALL(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	RCVD_COUNT_FIVE(0.00)[6];
	REDIRECTOR_URL(0.00)[urldefense.com];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_TLS_LAST(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	DKIM_TRACE(0.00)[lists.infradead.org:+,ametek.com:+];
	MISSING_XM_UA(0.00)[];
	FORGED_SENDER_FORWARDING(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[52.101.85.31:received];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: 1xy95ntp3geea59fqgq3phjkiuxqp7wx

SW5kZWVkLCB3ZSB1c2UgYSBMUzEwMjZBIG9uIHdoaWNoIHdlIGhhdmUgcnVuIGJhcmVib3ggc2lu
Y2UgMjAyMi4wOQ0KDQpUaGUgb25seSBtZXNzYWdlIEkgc2VlOiANCmhhc2ggbWlzbWF0Y2gsIHJl
ZnVzaW5nIHRvIGRlY29tcHJlc3MNCg0KSSB3aWxsIG5vdCBiZSBhYmxlIHRvIHRoZSBlbmFibGUg
bW9yZSBtZXNzYWdlcyBmb3IgYSB3aGlsZSBhcyBJIG5lZWQgdG8gcmVzdG9yZSB0aGUgZ2VhciB0
aGF0IGFsbG93ZWQgbWUgdG8gcHJvZ3JhbSB0aGUgYm9vdCBmbGFzaC4NCkkgd2lsbCBwcm92aWRl
IHlvdSB0aGUgaW5mb3JtYXRpb24gIGFzIHNvb24gYXMgSSBjYW4uDQoNCg0KPiAtLS0tLU9yaWdp
bmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBBaG1hZCBGYXRvdW0gPGEuZmF0b3VtQHBlbmd1dHJv
bml4LmRlPg0KPiBTZW50OiAxMSBEZWNlbWJlciAyMDI2IDE2OjM1DQo+IFRvOiBSZW5hdWQgQmFy
YmllciA8UmVuYXVkLkJhcmJpZXJAYW1ldGVrLmNvbT47IEJhcmVib3ggTGlzdA0KPiA8YmFyZWJv
eEBsaXN0cy5pbmZyYWRlYWQub3JnPg0KPiBTdWJqZWN0OiBSZTogYmFyZWJveDogMjAyNi4xMSBv
biBsczEwMjZBIGJhZXNlZCBib2FyZCBmYWlsaW5nDQo+IA0KPiAqKipOT1RJQ0UqKiogVGhpcyBj
YW1lIGZyb20gYW4gZXh0ZXJuYWwgc291cmNlLiBVc2UgY2F1dGlvbiB3aGVuIHJlcGx5aW5nLA0K
PiBjbGlja2luZyBsaW5rcywgb3Igb3BlbmluZyBhdHRhY2htZW50cy4NCj4gDQo+IEhlbGxvIFJl
bmF1ZCwNCj4gDQo+IE9uIDEyLzkvMjYgMTozNiBQTSwgUmVuYXVkIEJhcmJpZXIgd3JvdGU6DQo+
ID4gSGVsbG8sDQo+ID4gSSByZWJhc2VkIGEgQlNQIGZyb20gMjAyNi4wMyAgdG8gMjAyNi4xMS4g
VGhlIGJvYXJkIHVzZXMgYSBOWFAgTFMxMDI2QQ0KPiANCj4gSXMgdGhpcyBhIHR5cG8gb3IgaXMg
aXQgaW5kZWVkIGEgTFMxMDI2QT8NCj4gDQo+ID4gVGhlIGJvYXJkIGRpZCBub3QgcmVib290IGFu
ZCBJIGdvdCB0aGUgbWVzc2FnZTogIWhhc2ggbWlzbWF0Y2gsDQo+ID4gcmVmdXNpbmcgdG8gZGVj
b21wcmVzcw0KPiANCj4gQ2FuIHlvdSBzaGFyZSB0aGUgd2hvbGUgbG9nPyBJIHRoaW5rIHlvdSBz
aG91bGQgc2VlIHRoZSBoYXNoZXMgdGhhdCB3ZXJlDQo+IGNvbXBhcmVkLiBUcnkgYWxzbyB3aXRo
IENPTkZJR19ERUJVR19QQkwgZW5hYmxlZC4NCj4gDQo+ID4NCj4gPiBXaGF0IGNvdWxkIGxlYWQg
dG8gaGF2ZSBhIGhhc2ggbWlzbWF0Y2g/IEltYWdlIGJ1aWxkPw0KPiANCj4gSWYgbm90IERNQS9t
ZW1vcnkgaXNzdWVzLCB0aGUgaW1hZ2UgbWF5IGhhdmUgYmVlbiB0cnVuY2F0ZWQuIElmIGl0J3Mg
VEYtQQ0KPiB0aGF0IGZhaWxzIHRvIHZlcmlmeSwgY29tcGFyZSBhZ2FpbnN0IHNoYTI1NnN1bSBm
aXJtd2FyZS9sczEwNDZhLWJsMzEuYmluLg0KPiANCj4gQW5vdGhlciB0aGluZyB0aGF0J3MgbmV3
IGlzIENPTkZJR19ESUdFU1RfU0hBMjU2X0FSTTY0X0NFIGluIFBCTC4NCj4gDQo+IENoZWVycywN
Cj4gQWhtYWQNCj4gDQo+ID4NCj4gPiBUaGFua3MuDQo+ID4gUmVuYXVkIEJhcmJpZXINCj4gPg0K
PiA+DQo+ID4NCj4gPg0KPiA+DQo+IA0KPiAtLQ0KPiBQZW5ndXRyb25peCBlLksuICAgICAgICAg
ICAgICAgICAgfCAgICAgICAgICAgICAgICAgICAgICAgICAgICAgfA0KPiBTdGV1ZXJ3YWxkZXIg
U3RyLiAyMSAgICAgICAgICAgICAgfA0KPiBodHRwczovL3VybGRlZmVuc2UuY29tL3YzL19faHR0
cDovL3d3dy5wZW5ndXRyb25peC5kZS9fXzshIUhLT1NVMGchQW0NCj4gTEs4RkNSdFAya1VGeFRx
cTNiVXg4Wnl2ZXNOY29ya2Rnc1g4SC1QNTZiLQ0KPiBEb1pkQm9Xc0NiZGlvMERrREE1WUQtOGM4
Tk9GdVREUWZlWVE5TGlzd21KQThBJCAgIHwNCj4gMzExMzcgSGlsZGVzaGVpbSwgR2VybWFueSAg
ICAgICAgIHwgUGhvbmU6ICs0OS01MTIxLTIwNjkxNy0wICAgIHwNCj4gQW10c2dlcmljaHQgSGls
ZGVzaGVpbSwgSFJBIDI2ODYgIHwgRmF4OiAgICs0OS01MTIxLTIwNjkxNy01NTU1IHwNCg0K


