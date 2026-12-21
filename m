Delivery-date: Mon, 21 Dec 2026 13:40:52 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xfchA-004EWM-0y
	for lore@lore.pengutronix.de;
	Mon, 21 Dec 2026 13:40:52 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id B953C2021DB
	for <lore@pengutronix.de>; Mon, 21 Dec 2026 13:40:51 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=rOrFz65C;
	dkim=pass header.d=ametek.com header.s=pphost header.b=MKgfgy8y;
	dkim=pass header.d=ametek.com header.s=selector1 header.b="livl4uj/";
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=reject) header.from=ametek.com
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797856852; a=rsa-sha256;
	cv=pass;
	b=S57DKZVkeuhJkGDskVV7BJlyv3b2FNGGlHMvBX5UY5fgLyjILOtr3d/TFx0iSBTqao9y32
	KqTQ/544MzPgfcc04qC4iX0bknVnNV03HMLLQL4JqhliFYSqRpzvmISDK/s/0EmI32Pep2
	R4/kH0dNS/LKfHeRN8/l6KVrmhmR+yx/H1qCp48R/BBRZG9mQDVEm3TZD48NS/J6ayFDhI
	S5Did4GuKZwKZPQark1kXMWC+jHPwYmGAordHYJpy8hwJh/86PAj/CiRKmhuLAhQLoQbe0
	bA7Zb7iL/IbITGgSCs2NrREf5hF4SIJTb/a/K5Ljawd7BzCyFXROfDs1Vbqp6g==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=rOrFz65C;
	dkim=pass header.d=ametek.com header.s=pphost header.b=MKgfgy8y;
	dkim=pass header.d=ametek.com header.s=selector1 header.b="livl4uj/";
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=reject) header.from=ametek.com
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797856852;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=xx/UsMgifPBznYb9OBLUbkV+nbtYNhMhDlxdJB+xNiw=;
	b=L0RvGhmU5jhhtL0MQdfT9TEW7XOdguOoqcEQV1CLHuyUqHfkZsTQahL+dItgzK5XcdNXj1
	k3TSwZIb8xSWS9UadA81h6c94J34K666x2oIP4tjL02hcgUb0ABpONxerlcCuwxk0/F1my
	CSU5o9/DJ+UzgemREiuTDe4nhWxRgQS3pPEtPF1V0OBtWWVAFZ+zYrb8202YBvm1jdgxD6
	ybPCb530EJcjlKpXEGMyObSLOKkGIqCBhA3jR1U4Uxfxi8R7SutyYqinHn/sqSPHsOD5cW
	NcdI+2UNuVEmhx1M1zWBQVPuAzFzEzvytoYLvxCYFcDPxUUQttc9S8TqcDbSdw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:Subject:To:From:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=xx/UsMgifPBznYb9OBLUbkV+nbtYNhMhDlxdJB+xNiw=; b=rOrFz65CQR0jjpq9RzShFnDCMY
	jZ78wzwVwJ2cComsSmqO0F57H/jXAsDo+z0bjkHzCaFJjQypmDYQYjxtdphik09ry4xl1F+2s6L1m
	BRzLqIsCcoCNW9E/NYTe0j7mQhDv28GlmfZwr5esrhuiEm0wMsLpsHAVfJ4htFaeRJzek62OziGLv
	PECU7+wd/DucBbpk5n0P2VXoxPjoDahmJVSNMSbZd1MGL0PN6JEiyQO1pAe3N7tq/cSuFE06M1Ozt
	/W2MdH5f6cvoWSgntT0ACl3nK8ZANjnIm4Eod0Qurz5MIity0VN0N4cIqBnRDtORWxy4VEg125ItU
	KQBCSVUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfcfw-000000080U2-0Jb0;
	Mon, 21 Dec 2026 12:39:36 +0000
Received: from mx0a-001ec801.pphosted.com ([148.163.144.146])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfcft-000000080SU-1uwO
	for barebox@lists.infradead.org;
	Mon, 21 Dec 2026 12:39:34 +0000
Received: from pps.filterd (m0163884.ppops.net [127.0.0.1])
	by mx0a-001ec801.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBSw6t2558387
	for <barebox@lists.infradead.org>; Mon, 21 Dec 2026 07:39:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ametek.com; h=
	content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pphost; bh=xx/UsMgifPBznYb9OBLUbkV+n
	btYNhMhDlxdJB+xNiw=; b=MKgfgy8y0bk/vGeV0dCkZFfmdnacPpFL5GmexwyGc
	Pa5UJ6ToGoSvwaQ6mBBPhmLmQ7h5zLW7OIR5w5NEHNSoYtd0l812d80SyLsrQ/AZ
	Su79O0eDCDZz3Ycs/GWylM24NEfi5tu/HzSXryhozKn2VUXG9qy1yHc87SOhh/Eg
	mOjG7KQmoaOoMI7AL96L/Di6eh8iJBiUaQK6kFRK0Qi1EpHfzfyO/Zd5vcMYdGFI
	i4zoguoiNijT8Db9kf9lUGrjGMS8KtuhVgCqJpbkVNnjMmx6bp7Q6FMTkPEpkDmk
	dkZfWvzmxFUqiaQOz4UCjjLqkyHLIQEZ+vZ82Cp+9YvMQ==
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11011060.outbound.protection.outlook.com [40.93.194.60])
	by mx0a-001ec801.pphosted.com (PPS) with ESMTPS id 4jnmpm5gr9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <barebox@lists.infradead.org>; Mon, 21 Dec 2026 07:39:31 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PPyt3OR9+BX6fA+4CFWZkq7FoSRc/I8YdKczi5wWuaBfkr09JEECQw6iMO87ZBMgtzA2i5Ntqk1E6RmeK01um8UjKihgMjK248/FHooyPf/Cxg5whmKQ0Ou+2u1or6wiX2ARrf4oJr48vRMq4gwKUMbYYkMVmzuGf0RjvabEq01utUUUN3nSHbGOPWwFPogvgROZOIDhrEETkwtGfZxEyNr4nORevqb1eqXv7RKri7XCFsG9wf3Ppstay3VFX3pAhRyfvZj6ll4JguNiL7WoYXignAyCLRpCoajg+oYKAqCnA1VBPQauPzCK8ykEsJC8hBkihldLx+EasigI5hi/+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xx/UsMgifPBznYb9OBLUbkV+nbtYNhMhDlxdJB+xNiw=;
 b=fWm0ITL6mn3Su/gdUw65us6X3dWrtof2+3u4k1nv5dqYQX9PG0+N7AQxp5vQScKuYq0q/vXdVHFuTMhIZXXnVzvwHsGxEstBwwaTkxfeBv5RZ4cUnlFBiM8PZLOjmb0luKzJ3wgTqyXqOeIjOLzrOxCMMjtcQSlnuJ6BdLpaASkoQnpu4CN7g4UFotmiaF7Hb65eyBWMwF41+FkVOIiA7TQoKzvJmKtNbsVgXt1CDwoo3mBR+oX1UYgSk/+h8D4RhwxvNiA0ezUTEkjdtmzcp6iG3L/dnyNW5fYN0o9KmHKhg8ZetJpk87HUHUlLzmOQHQu5+qVfDm4MzZwIlgG1QQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=ametek.com; dmarc=pass action=none header.from=ametek.com;
 dkim=pass header.d=ametek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ametek.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xx/UsMgifPBznYb9OBLUbkV+nbtYNhMhDlxdJB+xNiw=;
 b=livl4uj/kn5pn+P9gJJ6hqeMy7JdrTPOGYribfpYqlkIDx3ZJuleFEvLSNCtGUY7IOciUy3OjAIIJKkAuVCA0L9N01tyvo37p5ElybJNV0JIXgqrlraLdw5RANcEzbHJ9SdtcrSlOi/rI4pTzYV8JpYjbChAPG1Q4QXD/iwAgCE=
Received: from MN2PR07MB6416.namprd07.prod.outlook.com (2603:10b6:208:118::26)
 by DS0PR07MB11021.namprd07.prod.outlook.com (2603:10b6:8:1fd::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 12:39:28 +0000
Received: from MN2PR07MB6416.namprd07.prod.outlook.com
 ([fe80::3a4a:671f:5b70:3986]) by MN2PR07MB6416.namprd07.prod.outlook.com
 ([fe80::3a4a:671f:5b70:3986%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 12:39:28 +0000
From: Renaud Barbier <Renaud.Barbier@ametek.com>
To: Barebox List <barebox@lists.infradead.org>
Subject: LS1021A secure boot
Thread-Topic: LS1021A secure boot
Thread-Index: Ad2RSAW6qSF4FabpRmaOFmvtAg3NBw==
Date: Mon, 21 Dec 2026 12:39:27 +0000
Message-ID: <MN2PR07MB6416BA8C79BE2960A2C755A3EC592@MN2PR07MB6416.namprd07.prod.outlook.com>
Accept-Language: en-GB, en-US
Content-Language: en-GB
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN2PR07MB6416:EE_|DS0PR07MB11021:EE_
x-ms-office365-filtering-correlation-id: 567d3949-26a9-440b-697b-08df5f5f73d5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|38070700021|11063799006|56012099006|18002099003|10067099003;
x-microsoft-antispam-message-info: VRK2sjNhFNBYfA4vdQMNwoaEk0YEp597QScaKvYrscl9+jzGpBKzi9FMhbdctfpx51VKWhMOZH4H+VhQPAO2JgOXcoP0fDOytHeoTZ8Or755lDMmVzu4qreZxoNNqzC275QqTNudbrB7EqxB2xwSbicRWhLEYHej+e/xXULrsKxGkPLmv20iIEOSLdNGs+eDyOyJz7xm8v/cu+N3yC9XhZ0SNWpdyzPJZXTwWR7hVYXM3rJnXZfHx2/ID8G+wKjRy8TjnTHY4Hi7uWauwlMf2gGC4szlxWhekHW6q3X0oZsHee8j+zstojuEIby/+RC4z/UEHeAHNiHN8AaQ4akbVye2UWsXtmdbWrfHvuS90PkdQbVtNMyNEGSluZaV2MOPYq0yaQk6R2OVpBiHL7dwFQs6Cvxz61JRPiAluowwV5wEVJ08+Lw6Gk/d17Lr4xBJJNbJWcYfMkwUWP4jsX+Vmrgz8wOjORVcEKVpmJuT0QNeWANdz+YGKnOuvf7ooHOsU8t8SDtQW4eSD9VYlVXcyhwjvCQ8EDhSGVBMQrxUKoS7+gS+fgD+sRWxt21RW9hDtZOf9X7upWNqnaYtDsST/rc29pYIsxWaeScZp02i/5+5bLSY9fp2g25Q7t4IcqhSzv85e2TY1uYFL+DsjTuZ3aFVK/E/JtrSa9oxgYkQJMOOuzCzkaAEGsjRPzT8fY4bxcWCg2GWId83bpMSvpXxw0HWaKSZWPeEZ/n2xbB2LE4=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN2PR07MB6416.namprd07.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(38070700021)(11063799006)(56012099006)(18002099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?i3gxZjU+j6ECdGFZvmK9A5jJ3bDEps9BZcurRoj94LPYnsg/G5qyhP2+lw?=
 =?iso-8859-1?Q?G2BC9XO3m0YuTUfsuiSESJPu+VAiKEkD0LbAUreyw/8FN2E8DAbRM8erTS?=
 =?iso-8859-1?Q?f3f/+BLIBRVmdooCz6bAOUVnTHdaOX8msIOqSHfug4jgx1gO81in0vzu6o?=
 =?iso-8859-1?Q?SZsVRPuDspSihd8Wxjf4SDjVX1mrV/36NNB6p3a8V9ZOk7eHZ/ivW6zYqG?=
 =?iso-8859-1?Q?RyxJobHY/IO0hsjpcdK4MjAHc2MO9g39exs5QEUcojwCwBf25vaTJG5ROX?=
 =?iso-8859-1?Q?xYzKY0CKXOzZpCmt/VCkodbifGGTzahmaKsLltrB+HrDoE4Txv6Atb10sF?=
 =?iso-8859-1?Q?nePipWWQGNLvLHP5CoJYcZ7242MooLgnf//5w67VpBFEUX/SIshYQjIaxf?=
 =?iso-8859-1?Q?xa4h6KXrprLmcLz2dcfiX/oyJYmHHbuOgK6EqcNGDE7gfxlLrlIZ6gGvUT?=
 =?iso-8859-1?Q?sCus3pSY/+axBRxeyfHWl39J5MP9He4Unu0MhMtcyqHfveCne37UHl+QnU?=
 =?iso-8859-1?Q?dV8CYLyj4/8azAaX9Q75dE8VMYPgFimwsrNAS9BwLRbi3cL0HFVg3DXaon?=
 =?iso-8859-1?Q?Mc9c3MfJ3H3gkhkQmZQKRgxA6nMuGV7PrIi2Tl4twRw/aufAMbvK8veMS+?=
 =?iso-8859-1?Q?uop67wh+6Ggd6fCDVKVW5PkeJEHDub36+5KvZ7hUNyS3pGjMIEbsKkFFI3?=
 =?iso-8859-1?Q?CagkSM5aFqZV0d7ELleIk0nbypbd435hnNIahPcEtoLoE67ZsaQdKUsopB?=
 =?iso-8859-1?Q?+1i+qAchYb5o1sBgbliyLKRudHK3c7dlvFzBlJnIaEd5ddNOkSLKsD9Ga7?=
 =?iso-8859-1?Q?deUXw5D10N8HHLeLwyYBjgSxd/9DldwZaVumsrOYh6YazwbiMxtkUwp3hC?=
 =?iso-8859-1?Q?OcqSqVWHplyWAdMnicYrshkyo4yt61kbBkSmg5OyvHVstMkYRzzmEhnvfX?=
 =?iso-8859-1?Q?nlfnR9FiUol2MVfKogmLr4N7ZE6YYgv6jO3smMeYSybn7+i/KOd7Kkeqyj?=
 =?iso-8859-1?Q?2tw6C1XpOBM09oiYAlgwofkgyVQsgzSyYMY5J1/LKu/KU2aLUjCTtWnvsY?=
 =?iso-8859-1?Q?1eUk4W+hGhtfG7Clx9YEEODuzQH5wmC0VntcWBRKLpp74vHfJFgwY/N1So?=
 =?iso-8859-1?Q?0ccG/DXbtoz9Gr5JhFc5DvWR8bHjULYW6ZLRjVlw/SXkjT6Rammv/iglgb?=
 =?iso-8859-1?Q?Z/h4Q662gpzsuZPTWYKdUtjZJCcVBrg23yYfxIVYfpi0BEgtZLKWrTVYbg?=
 =?iso-8859-1?Q?awUodnobMQgsYeQlPISYucDbi+ITjT2h1J6vzT5sJ9WAFlS+Jv1bbop0sN?=
 =?iso-8859-1?Q?WJsIJe9UR8Y7Lk+Ni61tSCSHXyvZxAbhfHFQ59P4K3yJPJ2EbYJZjISWUF?=
 =?iso-8859-1?Q?G0ojfupzyBL+heJxJrqhl+9FNAxZbfET1Xy5/wpiaJBy4Z4frwyMR4Jwu6?=
 =?iso-8859-1?Q?O5zqn60xEuvgaoy9o29ayDwa9kLX5/e/EiJbSf6U4y/fG2xN7cN55SkgcA?=
 =?iso-8859-1?Q?8CjIKSN582rj1UUjN8BSPqiIoWqETz/6vA3ImMLC4z7pmQemow7xWfTfJQ?=
 =?iso-8859-1?Q?N2LSWq6OFpdWoOOxleQqMH6YCrhKUMUteKufmlu/RLJHeyO/egOIfSkPE1?=
 =?iso-8859-1?Q?PjNuw5eCqTYJbMQxvBUeOSUvo2Ntr1hs/IiB2JirFCQrwGpgYRkpg05Rna?=
 =?iso-8859-1?Q?/SfnBGZIWKDNo77D6U09oaxvKyS3Chq11/LAOHt07assaVhYL/UhB44lfl?=
 =?iso-8859-1?Q?t8Xlq09QWhIoqyy5f2VIpnff1eDL9SOaTyGpOPsvMHewoUywHbxPFWAqBv?=
 =?iso-8859-1?Q?fgLWrSNigQ=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: mflbjNoRaYUP9dki5Bokh2WC7sdbIkspeEMCh3n1mpNkf6htLhoMWj8lb/mKSbOaMJfxPUOI0dMZF9GjSsloX3n7NZnbWjqI+UyR5dpsiL6EQ+aD0HeKCo0MGs5TGsQ6aqZC3G/J7ClClR94QFSNJsbQ3cql7spIqXVga1XgmvBYE2iPV7JaWCBLnZAdS5Frmkk2kqH7lZoSwfNl0HKDhhDYDkAKPp/n9jGy2Vu6Cg7HPW734i+EfqjP0RrBnWHvcJeSD7BhjUNPFrMqsk2cbFbXeVtBZpp/9bHhIz1QylaTOTfr87A1A1ptFaPmaB4E9lVkcw/MKoRCAgo1Hu9e8Q==
X-OriginatorOrg: ametek.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN2PR07MB6416.namprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 567d3949-26a9-440b-697b-08df5f5f73d5
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 12:39:27.9233
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 31a88536-e2ab-44b5-837e-5110158247ab
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: jBOkPDtJ55kOabfDQbS1OKYNWqKld+BHU3naj4Ptmn4jm5s+cQoy8EF6NEZO3nqTGnFNqmwtUoXb4/tzHpVWJXeyjHroT8ExiJaizYpP4js=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR07MB11021
X-Proofpoint-GUID: 1fVWfklbQjhwk1yrlAO7G4DqUh66lUTl
X-Authority-Analysis: v=2.4 cv=OfoNnRTY c=1 sm=1 tr=0 ts=6b291e04 cx=c_pps
 a=kwi3Ow37oS+QRMqxGNLpqg==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=8nJEP1OIZ-IA:10
 a=pUM-KoujPXoA:10 a=m3P6IW4lH-wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=nxKGlp_yvOrowMGCFGNG:22 a=UmU36L3flJO2J9_xgPQD:22 a=LpXnpPx8AAAA:8
 a=ZtD5gZMtLbhK26EH2UQA:9 a=wPNLvfGTeEIA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX9B+D6jFleYT4
 7NrHmOILIJXOWEKS5Si95KXcBH0SYGcm+os3LtzwvsCeGaz9wzM8+PWxfd9kp3U3a17MoD0fp2s
 oJv9sGeS7xtNu7dNWTwpzseWlaB2V4w=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfXwju5Da20nwPt
 0kyQ3n9F8T9AtwMDF0on8EoAtM+yE7sA4Q8vc6GkPCnpyUlTqsurDlh0PQn3wxPO96Y+aE7lMwB
 jpOqj/RlY64Xa1zTZvR6WCCDDtYNELmxafYXzPdaKA/0tW8XM7jcV8cqKs1fHFomAQCfbiqpDot
 E4e2lJgk4soIWUo8eTa7OeO91Kh7pdj67OWO3h6Eh0fLxRIUUvy1TAwLSx5ITQ6NNSYgQjcNRXf
 2lRCStH9yoBqvDGXGbkXJXcXwbc7ZkTP3mCSVV2iAnjiFfp7+PG5cUaX1CBoUqFVW16WYoowYyL
 YPwyxqETrhIhWHzzN5UcP2/6E3cqtF/6XM25Uph89YKkhcAaAfN+UZHsj5+RGOceUnr2C+pPl7C
 3/9/0Oy4WF4FeVTIKvTLmWEJt8lSBujMKCPg3O0HPGYZDQOzYvuXzf514haEgHL3So9we+sUg5e
 WSKYtRBO3lDJOrgqLug==
X-Proofpoint-ORIG-GUID: 1fVWfklbQjhwk1yrlAO7G4DqUh66lUTl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_043933_521262_C6057E4D 
X-CRM114-Status: UNSURE (   7.94  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  We are looking into using secure boot on the LS1021A. What
    is present/not present in barebox that could allow the use of secure boot
    on the LS1021A? Cheers, Renaud Barbier Software Engineer renaud.barbier@ametek.com
    
 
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
 -0.0 DMARC_PASS             DMARC pass policy
 -0.7 RCVD_IN_DNSWL_LOW      RBL: Sender listed at https://www.dnswl.org/, low
                             trust
                             [148.163.144.146 listed in list.dnswl.org]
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
X-Rspamd-Queue-Id: B953C2021DB
X-Spamd-Result: default: False [-11.94 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	BAYES_HAM(-1.93)[94.61%];
	ARC_ALLOW(-1.00)[microsoft.com:s=arcselector10001:i=1];
	DMARC_POLICY_ALLOW(-0.50)[ametek.com,reject];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,ametek.com:s=pphost,ametek.com:s=selector1];
	MAILLIST(-0.20)[mailman];
	R_SPF_ALLOW(-0.20)[+mx:c];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	RCVD_IN_DNSWL_LOW(-0.10)[148.163.144.146:received];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	TO_DN_ALL(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	MIME_TRACE(0.00)[0:+];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FROM_NEQ_ENVFROM(0.00)[Renaud.Barbier@ametek.com,barebox-bounces@lists.infradead.org];
	DKIM_TRACE(0.00)[lists.infradead.org:+,ametek.com:+];
	RCVD_COUNT_FIVE(0.00)[6];
	FORGED_SENDER_MAILLIST(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_HAS_DN(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	RCVD_IN_DNSWL_NONE(0.00)[40.93.194.60:received];
	MISSING_XM_UA(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org]
X-Rspamd-Action: no action
X-Stat-Signature: peyq7bx4ug66qxtfwrja4ygxucy7r3z4

We are looking into using secure boot on the LS1021A.
What is present/not present in barebox that could allow the use of secure b=
oot on the LS1021A?

Cheers,

Renaud Barbier
Software Engineer
renaud.barbier@ametek.com



Abaco Systems | AMETEK
Abaco Systems Ltd, registered in England and Wales (02151516) at 2 New Star=
 Road, Leicester, Leicestershire, LE4 9JD, UK. =A0
VAT Reg No GB 927 559 189





