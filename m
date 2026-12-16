Delivery-date: Wed, 16 Dec 2026 12:16:01 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdmzJ-002Xe6-0z
	for lore@lore.pengutronix.de;
	Wed, 16 Dec 2026 12:16:01 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 84C572001F6
	for <lore@pengutronix.de>; Wed, 16 Dec 2026 12:16:00 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=eaPV1VPH;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=UGhq7FXf;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797419760;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=8CCxIEdmDuUPr11WIdqG3bF/z9bX6Xf7aggNUUX5Lyo=;
	b=eY6LbRJNa6TtyEx4NupNBh3tDYkzz9agq9djB4BmLWDurTRf3a+PbjjrEwkwtOaw1mkssQ
	8mXF5VCBtpUimfYzaOZP+ROBWXNkueBIjV80NjfxMSBPnnHRmbGMsr2H02jQtslkKv/bsf
	Gy0ag/bByx+60xDoS7P/GQcIfjcilO2fZENaQl4P30bDBKAUNwrFlvbTQpp13U6Zg+AXoB
	PWwaGLGwGt1qNUjDRl0WwjVOIR6P/1jWrLZ4WmKKekPg1ShfRoXly8no0ghlqkZOrTViPr
	b8gfzYadhZEKnzHeZ2hgLf8BTqHTFdoBzNrMwzqHHMDEA7LmijBWszimDbGXsQ==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=eaPV1VPH;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=UGhq7FXf;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797419760; a=rsa-sha256;
	cv=pass;
	b=YPwJMNUiyEXBWuQUOQHcj+7hGNrneQdgbiiCEGzvBzRULau+CcpcYq2J1Uq++Xz0r1Gp81
	jTZVseezq3uJtIMcV9ClzJVdVAhejVL1+0oSD+7/eS43bKoodWt8JChGnS2W02xlnZhRyR
	BlPcgQ7TdOy7goetkwmO2xBLg1hJuohjKnyud1O3bvxmdTYSAR8nEtWkGI8O9jlhAyw4tx
	4vDq79M6n1N9AdZTxdi9Y47Wxs0Yk6k778Zad5/vejEqeeaA2nRV8MQNLoFKRTe2LQYAeL
	EszkXP5FHSLCAvbVvOCtkRH/OEmgl0NxORxoj6bYoMdorpI5l7+9szOKLE6mZQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:
	Content-Transfer-Encoding:Content-Type:To:Subject:From:Message-ID:Reply-To:Cc
	:MIME-Version:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=8CCxIEdmDuUPr11WIdqG3bF/z9bX6Xf7aggNUUX5Lyo=; b=eaPV1VPHhhw3t3vz1kfkC7Nh3L
	ZdJmVm5LVQCGrUYtd6aRREFFR3Y18LBDOQv5hfVK7wHH73ASz32L3hTUgxgrVStBqWNEqafJPgANn
	1VYxVitJdvTwsPfDBtqHcjIKE8QZkch4xALm0hlPONEk6Wz9Uxc9LhJyk3GQPu8enxw1X2VcspE0A
	IAD6rtIry98li6a1a5HBD8cVcXevJ2HHGxttH9ZWMLvhLp5yZMZVdHliiaW9B6ERoTm18aVw/sypf
	R+j0DOkRD3FOI8sZNZOkpDrwxoaCWIGHk4TbP31X8WnBgqi7rzgccAoLHeX8dMi9QEv1KEcl0lGXJ
	Gw1dNyqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlgm-0000000DD8F-1DSx;
	Wed, 16 Dec 2026 09:52:48 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlgj-0000000DD7a-3fpr
	for barebox@lists.infradead.org;
	Wed, 16 Dec 2026 09:52:47 +0000
Received: from [127.0.0.1] (unknown [IPv6:2a02:560:5c0a:3200:9ebf:dff:fe00:fdb5])
	(Authenticated sender: sha@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 056ED201898
	for <barebox@lists.infradead.org>; Wed, 16 Dec 2026 10:52:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797414764;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=8CCxIEdmDuUPr11WIdqG3bF/z9bX6Xf7aggNUUX5Lyo=;
	b=UGhq7FXfj0Fo05WRkfq30gabbR51LAg6FqQ4uDndxkRo79naVM05CMpT/DE86hpo+TDmvs
	7p1CI9xyx8H7J5CmLzHDx3nqLve0Bqkykz1Yq1yyCeOiSTopqGRhmtnLZzEIKPMBbbfPjg
	uu5Y3LW2KschDGu6tJSpi3PGsdkZaBtYI9BPCF+tplST8s5P7U+kQLuG17jfbNUznoF92d
	x17ncwICEOTvycdkCUYMRiqce01vSAEh1Gha1A9v/LMW3a4cm/d723J7Nh1qjefmMRwp7P
	tNKiqRPsqC6me0dpRg57vhTrueKzuYnfOq58xiqKkaP+HiEcwpZl85J6zU5Fnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797414764;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=8CCxIEdmDuUPr11WIdqG3bF/z9bX6Xf7aggNUUX5Lyo=;
	b=R9IJS87agNaowWZHxlp2Xg587GGDWDNyqOxkngH8nEaxqWhG3Ind6H3fPiIPCuvG4WZo3n
	3jKIB472uYy3Ja11MiMbLA5SOxr5FU8gqsl0VPvC2esWFWLVbWfKmC+nMowD0+yYv39cIx
	KWjIUZSIbRMl0OhmFGf7EQgacr0gm03ivHVePEzbZH5jCKJk531NfDBX/724l3j0JF0sWX
	Hy3Mg4lYT8AmyWUQTUyVHZ+zrHmvms/4deivc66o8ikiQQrQ5p3vW85Z2CmUKRNdF65dd/
	/EaTanG+ZmTCdIc6QmiBvv5KM7Kx2EMyGpySdRc5bLIEPfk1THtWpuyvyZXKKQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=sha@pengutronix.de smtp.mailfrom=s.hauer@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797414764; a=rsa-sha256;
	cv=none;
	b=UPWXLCZipl7UOpMRvsizNZMB+FrIdOTPBijNS1AFvbgkeA/qOmZmLoP0ZP6aFLJqVqK32w
	60WlOc/RQMJqRGollKE1C2cSfoyGaNzotrbF6VZPG7lcOyF9GysZ2DAbUczF9N7Sn3gj8X
	LiA7xl8Njo27bxH4Ausjp9r7hhVL5anh5/wH2EsUl/0BbYPDli1c8ATM+3dB/FzrU29kY9
	A+NZZf1ZiS2lVascvz84rcPUA+ozuXwnIAStBH9gpnY1czq21fwXTEmbuMqJ8XQg0gigyX
	ZA0m/kaHKONcMmoFLHP1QyKYMsItz51k1j0DC1/ByAv1QYyWTIoykRvSMTwh9Q==
Message-ID: <feeb0e4d-7046-4769-86ff-8b3980f48bf2@pengutronix.de>
From: "Sascha Hauer" <s.hauer@pengutronix.de>
Subject: [ANNOUNCE] barebox v2026.04.4
To: barebox@lists.infradead.org
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 16 Dec 2026 09:52:43 +0000
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_015246_060006_EECCE21E 
X-CRM114-Status: GOOD (  12.03  )
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hi All, barebox v2026.04.4 is out. This stable release for
    the v2026.04 series has 119 fixes from 13 contributors, all backported from
    master. Here are the highlights: Security: - A heap overflow in the FIP parser
    (fip_image_open()) is fixed. Corrupt FIPs with duplicate ToC entries are
   now rejected (GHSA-xr36-vh7x-r97f). - Out-of-bounds accesses are fixed in
   the LZ4 [...] 
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 URIBL_BLOCKED          ADMINISTRATOR NOTICE: The query to URIBL was blocked.
                             See
                             http://wiki.apache.org/spamassassin/DnsBlocklists#dnsbl-block
                              for more information.
                             [URI: i.mx]
                             [URI: pengutronix.de]
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.0 DMARC_MISSING          Missing DMARC policy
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
X-Rspamd-Queue-Id: 84C572001F6
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-62.41 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	MISSING_MIME_VERSION(2.00)[];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RCVD_TLS_LAST(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	DMARC_NA(0.00)[pengutronix.de];
	MIME_TRACE(0.00)[0:+];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	TO_DN_NONE(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_NEQ_ENVFROM(0.00)[s.hauer@pengutronix.de,barebox-bounces@lists.infradead.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	MISSING_XM_UA(0.00)[];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: yw7n3rnqihoaunhws35qb7jbh6yza4hk

Hi All,

barebox v2026.04.4 is out. This stable release for the v2026.04 series has
119 fixes from 13 contributors, all backported from master. Here are the
highlights:

Security:
- A heap overflow in the FIP parser (fip_image_open()) is fixed. Corrupt
  FIPs with duplicate ToC entries are now rejected (GHSA-xr36-vh7x-r97f).
- Out-of-bounds accesses are fixed in the LZ4 and bzip2 decompressors, the
  jsmn JSON parser and the virtio scatterlist handling.
- dm-verity no longer lets the superblock override the root hash, and
  security policy parameters are checked for sanity.

File systems:
- ext4 validates inode numbers, symlink lengths and the root inode, and the
  triple indirect block lookup is fixed.
- Double frees of symlink targets in jffs2 and ubifs are fixed.
- truncate is fixed on fat, ramfs and efivarfs: files grown by truncate are
  now zero-filled, and fat refuses sizes of 4 GiB or more. Files opened
  read-only are no longer truncated, and the file size is kept when O_TRUNC
  fails.
- The GPT partition entry size is now validated.

EFI:
- The EFI loader keeps booting when the runtime variable store is
  unavailable. It reports the correct block device size and does not
  install a file system on raw disks.
- Block devices with sectors other than 512 bytes now work as EFI payload
  block devices.
- EFI zboot Linux images are treated like other EFI-stubbed kernels.

Architecture and boards:
- ARM: memory ending at 4 GiB is handled correctly, and flush_cacheable_pag=
es()
  no longer touches the guard page. ARM64 maps normal memory Inner
  Shareable.
- Fixes for i.MX9 speed grades, Radxa Rock, Raspberry Pi, the Skov i.MX6
  state node, the PHYTEC i.MX8MM 2 GiB variant, BeaglePlay SD and AT91
  SAMA5D3.

Drivers:
- gpiolib open drain and open source emulation is fixed, and an off-by-one
  in pinctrl is fixed.
- 64-bit arithmetic is now used in clk divider, fixed-factor and i.MX PLLv3
  rate calculations.
- Networking fixes cover DHCP, the designware and designware_eqos MACs,
  virtio-net, 9p and the RTL8211F PHY.
- USB fixes: EHCI and dwc2 interrupt transfers, USB keyboard polling, DFU
  and fastboot.
- Fixes for the fbconsole and the dw_mipi_dsi video driver.
- The ECC crypto code got carry overflow and exceptional point fixes.

Thanks to everyone who contributed fixes and backports!

Have Fun!
  Sascha


--=20
Pengutronix e.K.                           |                             |
Steuerwalder Str. 21                       | http://www.pengutronix.de/  |
31137 Hildesheim, Germany                  | Phone: +49-5121-206917-0    |
Amtsgericht Hildesheim, HRA 2686           | Fax:   +49-5121-206917-5555 |



