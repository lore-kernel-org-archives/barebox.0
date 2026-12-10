Delivery-date: Thu, 10 Dec 2026 12:27:11 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xbcIp-000UiK-0a
	for lore@lore.pengutronix.de;
	Thu, 10 Dec 2026 12:27:11 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 358B82004C1
	for <lore@pengutronix.de>; Thu, 10 Dec 2026 12:27:10 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=zBUdG7e3;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=T37lgSew;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796902031;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=U1LgTj2O3NTzU42IOa8FP8rBrbNQwYQgakS3WUbzE9s=;
	b=bci1MlH5nIQoKLErh4O0TU6zB5U4ceGEfSCQcijRpyrObEZLbWMPvmktdDKjCmaiheTWDu
	LSNO12I1epzwx++rJGrcnvsaqDsmAQ/LBUz4aly0oJ3KirdowrgfecMxkYAwAbJqRpPvaI
	M2hyhyqRhDgHHjksFeeCnJ1ECpR2iLF5Z+971HCLzle+I+3UkUcVhtf0T/XJsdyc5vOMrr
	6Es3o/iSfsXM2sCIQP8WbwMTJLJpEWWX3Q7jPWvNDi33CjH5vgyXN2G5DruZXET7z3kqyq
	XfLvJgjwGUrIJuNbttK9MtncqrKJedGZEpQjAtzTOq5FocYaWyNjNmecj4g7IA==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=zBUdG7e3;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=T37lgSew;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796902031; a=rsa-sha256;
	cv=pass;
	b=EAyxUEif1rtZh8nfAtnfT2F6go8cz00vb5/cphmEEKtxjJmJrBUB7ih8V5C05Fj2dZicmk
	C5MOldbEp7YldxkyVM22H1ybI93A+zl4rimtZOO5r/f2pOO3YXeqTEE+oa+zE9q4Ac9YcE
	Y6E05VTWx8sO0nLA95zaKzFhYm9GjmShOkrl6M76cufS8Xr5R9rvbvr/qXWe/OHEfoqQUo
	wXGp5uQ5PHawELv/6o29rdc/ZuUpP33ty6JQW0mvU5uq6QMVNW2iKEpyveXjn9tTHtCU7O
	Yt0yAFPwzoS+Ni07UmlIVa8+hPF5+S2p0/naj0zfzGGFSdERHXdyPKN/pmbcJQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=U1LgTj2O3NTzU42IOa8FP8rBrbNQwYQgakS3WUbzE9s=; b=zBUdG7e3Gfh4Ry
	qLYdWLkaEMkZd4v7o1uA7AU9NNYSBFSUtJlpM/QkbTmItaxhawHgeApkwRYi/+/fAxPOscAPQDN/R
	FPKAsGCuKN339rCWPJgMuoD+Dfjq6Zd5uztFpqnOehN1B9LM71LKvIDVQnrcf+iRn7qGU0dXcwfzC
	azswZHrOCoeYQ41azlX5VuxQ8eiQB24wOsO7GZ3X9dURXeIm+P/gtx4OaOkrEExbgr2O31aDByld+
	gj03XdoCrH/EPCOPZh1Z64EmYNd7z96fX9Jp0Jj2XQCsOrIVKnnGxDdaZND7HJPOI8XVaTUJ0/UVw
	dEtW2/zUS0rCh78nsTzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcHl-0000000EjUy-1IBp;
	Thu, 10 Dec 2026 11:26:05 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcHi-0000000EjRR-0Edp
	for barebox@lists.infradead.org;
	Thu, 10 Dec 2026 11:26:04 +0000
Received: from ratatoskr.trumtrar.info (unknown [IPv6:2a00:1f:f805:b601:7635:1115:6b16:55f4])
	(Authenticated sender: str@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 9EC85205C6A;
	Thu, 10 Dec 2026 12:25:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796901958;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=U1LgTj2O3NTzU42IOa8FP8rBrbNQwYQgakS3WUbzE9s=;
	b=T37lgSewrS1zeaZL8yGN+ZC8/SV67f/yKpbWB/+0AZcpsRkRJtRn+JYaZiZcKjupqSfQjR
	FpRQLJeDHkKaC3KPE/2FhniNmR9O8XdUJ/R+QL65cNXETTTn08wEyeaAMU/R8TaX18qAdr
	/GCketQwg2YruYeVqFMI73eiBAj4ZBDG0WHRL+Cn508sSV7BwPw/JHN395Ow+UD8eHYqm3
	9ojQwSmHydQG1toFaNQcqCbyvaJcnBVvAt2lwNY6Nvx70BOyT3w/CCYkzSLw4trJVm64yI
	w+SFzMg31cxvMqdHBnpg4FBj+hYsd+fctsQ/qehyWjNLNI/ffkeUSap8pOEPzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796901958;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=U1LgTj2O3NTzU42IOa8FP8rBrbNQwYQgakS3WUbzE9s=;
	b=Nr37615vMWMcTO08G854Tok11gILfCEmMAwwLIw1MrggqYPF/xgcdXGQ+AbrYScjM6nKv+
	JqlKFDM9CqXiQ+aTyN1kKQcVD8xK4TlfQ+2HvDVqX3aAuYIOShwLlpVhaFQz6i3ZjZhxku
	AqSwIfHM6TrKXyy/CyxO8cpdQjhoJyMOKl8YNvsImNgE4oOaU4RI4GFGzmyroHIOYnrW9g
	muSBuKkeSObs++EYnBDqK6BzYH8JgFUgecwP6NKmFpq+DuqL6V2AdCwp/gBlSK1ZT7pMoG
	WiutFncR4QNy+jNuipOOGPBmwGnGBp8JxpjuPnmKpcZDzPZChDjkk5jzJRtDyg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=str@pengutronix.de smtp.mailfrom=s.trumtrar@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796901958; a=rsa-sha256;
	cv=none;
	b=RHKI/b9K+TY97hjqyyZknU3pD0UjfFPr/QkJF0EhlcfKbU1Yg8OSPNdQSCzczuw5XRb2H8
	aIbLxF7sjWH4R+I1JTplSAkAPB6rr32WHBbOmjGsrQbfvGtGjvGIjm21SSvkiNSOsjdwL0
	/TvsyZdoiDt85YmNXpvv6KApXt+qydBEiEglgdzxSz5fFkOUad3F1cSvDVvgUW/d/rrXt1
	9qU7NXB7qGTHVm02A0wVPpMTvR7e0euIxuh29qLC+uX7Qu7So2Bl3fbE4/Dpmd/5Y6sMpc
	stJWSZ6kMnGWR53aUir6a/FCy7S0FM/ncOzYoX1jyJ7XlqwPQj0/waU4tndWzQ==
From: Steffen Trumtrar <s.trumtrar@pengutronix.de>
Date: Thu, 10 Dec 2026 12:25:24 +0100
Subject: [PATCH 04/12] common: imd: build for the PBL as well
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-v2026-11-0-topic-socfpga-c5-pbl-xload-v1-4-51c5f0c114f3@pengutronix.de>
References: <20261210-v2026-11-0-topic-socfpga-c5-pbl-xload-v1-0-51c5f0c114f3@pengutronix.de>
In-Reply-To: <20261210-v2026-11-0-topic-socfpga-c5-pbl-xload-v1-0-51c5f0c114f3@pengutronix.de>
To: barebox@lists.infradead.org
Cc: Steffen Trumtrar <s.trumtrar@pengutronix.de>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1682;
 i=s.trumtrar@pengutronix.de; h=from:subject:message-id;
 bh=M7ey20sWs9A1lafPsXPkhzG+J1fZ41X/WSFz5PB9vdA=;
 b=owGbwMvMwCUmtVehiCsuTInxtFoSQ7ZUj4s7373sqox0azthAZPvgk+OSic3MNXa+MvpH+K9t
 s3vfW1HKQuDGBeDrJgii8rCCj5Rjw+ekdNEuGDmsDKBDGHg4hSAieyazMhwuWXOliML9UTOtzv/
 S2w6KGX7m+9cZ6+dqEgV4xL//LdaDH/4RT/4q3P5LRHtuzRlZ1+odc+FNzMvtO66+9Bo5ial8jM
 cAA==
X-Developer-Key: i=s.trumtrar@pengutronix.de; a=openpgp;
 fpr=24A1780E1548F0495996140A1ABD20720A5E5622
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_032602_248983_464BE4BD 
X-CRM114-Status: UNSURE (   9.70  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Allow a PBL to verify the CRC32 tag of the image it loads
   with imd_verify_crc32(), for loaders that start barebox without an xload barebox
    proper in between. The functions the PBL does not use, imd_command() with
    its file and environment access, are dropped by --gc-sections, so PBLs that
    do not call into it stay as they are. Compiling imd_command() for the [...]
    
 
 Content analysis details:   (-2.8 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.7 RCVD_IN_DNSWL_LOW      RBL: Sender listed at https://www.dnswl.org/, low
                             trust
                             [185.203.200.13 listed in list.dnswl.org]
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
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
X-Rspamd-Queue-Id: 358B82004C1
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-64.51 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	RCVD_IN_DNSWL_LOW(-0.10)[185.203.200.13:received];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	FROM_NEQ_ENVFROM(0.00)[s.trumtrar@pengutronix.de,barebox-bounces@lists.infradead.org];
	RCPT_COUNT_TWO(0.00)[2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DMARC_NA(0.00)[pengutronix.de];
	MIME_TRACE(0.00)[0:+];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	NEURAL_HAM(-0.00)[-1.000];
	MID_RHS_MATCH_FROM(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: foh7r5ediszimwj4tepom8qg8wuc4kje

Allow a PBL to verify the CRC32 tag of the image it loads with
imd_verify_crc32(), for loaders that start barebox without an xload
barebox proper in between.

The functions the PBL does not use, imd_command() with its file and
environment access, are dropped by --gc-sections, so PBLs that do not
call into it stay as they are. Compiling imd_command() for the PBL lets
GCC see that imd_concat_strings() returns NULL there, as malloc() does,
and warn about printing it with CONFIG_PBL_CONSOLE; skip such a string,
as imd_command() should when malloc() fails in barebox proper as well.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Steffen Trumtrar <s.trumtrar@pengutronix.de>
---
 common/Makefile | 2 +-
 common/imd.c    | 2 ++
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/common/Makefile b/common/Makefile
index b1045c3acb..384ef84b89 100644
--- a/common/Makefile
+++ b/common/Makefile
@@ -83,7 +83,7 @@ obj-$(CONFIG_FITIMAGE)		+= image-fit.o
 obj-$(CONFIG_BOOTM_FITIMAGE)	+= bootm-fit.o
 obj-$(CONFIG_MENUTREE)		+= menutree.o
 lwl-$(CONFIG_IMD)		+= imd-barebox.o
-obj-$(CONFIG_IMD)		+= imd.o
+obj-pbl-$(CONFIG_IMD)		+= imd.o
 obj-y				+= file-list.o
 obj-$(CONFIG_FIRMWARE)		+= firmware.o
 obj-$(CONFIG_UBIFORMAT)		+= ubiformat.o
diff --git a/common/imd.c b/common/imd.c
index 6af5bac576..38805e9390 100644
--- a/common/imd.c
+++ b/common/imd.c
@@ -507,6 +507,8 @@ int imd_command(int argc, char *argv[])
 
 			if (imd_is_string(type)) {
 				str = imd_concat_strings(imd);
+				if (!str)
+					continue;
 
 				printf("%s: %s\n", imd_type_to_name(type), str);
 			} else if (imd_is_crc32(type)) {

-- 
2.56.0



