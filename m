Delivery-date: Thu, 10 Dec 2026 12:27:13 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xbcIr-000Uih-2e
	for lore@lore.pengutronix.de;
	Thu, 10 Dec 2026 12:27:13 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 5410F205C64
	for <lore@pengutronix.de>; Thu, 10 Dec 2026 12:27:13 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=NvxilUIr;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b="bBteqs/T";
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796902033;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=lewEwTVBzIHeIybVzKR+YwcoLbTfaYRlrVMz0oruN+A=;
	b=C+JkntS/e9xPlXIWxAS1CN6gT/3GHu2U6OyvHN8MOUop4yJxXq1r7EXSS4Y+GJd280hkrO
	90/nkePzHYRk+Zvl+da7cS8Fjd/0/7Y+CAXdqEDM1KAkD8K43BAnL2/AVWv8RxvrwtVIP9
	bfe/774Po5/79KXoElb51x6WMDK5E7vtyPPDknYvhC242axiZ4XOTxh9l5vBT5eDEQQic0
	IP8j9RnWBYkXF/nXD8x+rGN8DSV/zVDV03den8EkknaLQeH4hG3iRMFbxEsyEjSZsgVRgi
	IXpoUFdKLTS389ulB3YfvGuDIzy80tFkivz5GbZihX1R5pxbuv5HmQQJSqvEbw==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=NvxilUIr;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b="bBteqs/T";
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796902033; a=rsa-sha256;
	cv=pass;
	b=GyDzjVBzI2+XsHa/azKrOEMukzEEFNdyl2k8y8InCORFluXVQhgwah952SX3Ot7rliz6Gh
	+Ap2G3OSOqIDszGhwnD0WLtk4GkalfEBTw3FHTIXOCSO37G8Tzk5FeuwQh1whUHwSywM9k
	r5rC3JhvsmbtEgSIYX9GTgcE3c1H2hhXQq9xncoghj3gPTz+169siOP3nc0BT8DxYGXZyO
	Bz7szbd7O1lhJ6khmv9Ax6dzr77ue1j9Ymm4Zps12XzA3vWJt8SBaIKcXSn7vgJIKUmZ3o
	yIYs367As02uc81MBZHF1B/ADBIcrFvjsgFTQQq/RmnnJYkkqVzOPqzFJzBBBw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lewEwTVBzIHeIybVzKR+YwcoLbTfaYRlrVMz0oruN+A=; b=NvxilUIrx2IkFB
	wANuWedm1zITg+msiNzgkt6Z5f42UZ4lgV4WyTzHO/IZSWtS33rmb0rA9K/nOCrFxPshCbNf1PH/z
	sfHtdhSVrNUy/aiGE8WCbdIIpTgBb00nO59tycNaGlbtNbzcCpJkEg3N1O7K0E4GE/91/L7PAuTul
	NCfPgdCeIiTuromoBw7nm4EB/AvP40Kh2KcM2bTPKqNows+JSH6lVXiPlSy4Lvjb+odLabs3b4dWI
	kL769fp9nJdwRjWQTKa0uKR/cYbJX/hT09Db91VXkR2Y7w+Qtomq/Ef5QKGAc4lsYJwYGudPgT9ro
	3G62SJ6zehLimPtmJssQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcHl-0000000EjV8-1lSE;
	Thu, 10 Dec 2026 11:26:05 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcHh-0000000EjRQ-2n5s
	for barebox@lists.infradead.org;
	Thu, 10 Dec 2026 11:26:04 +0000
Received: from ratatoskr.trumtrar.info (unknown [IPv6:2a00:1f:f805:b601:7635:1115:6b16:55f4])
	(Authenticated sender: str@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 822E6205C68;
	Thu, 10 Dec 2026 12:25:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796901958;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lewEwTVBzIHeIybVzKR+YwcoLbTfaYRlrVMz0oruN+A=;
	b=bBteqs/TfxHjsxrkqPOzph5axrsVdxJFFO0Lx2d0nkQtjG2kd7iTv9E5Zzki5Q98XwYcDd
	Mia02jPnN2rDPlWZX2k9Bj9FCqLLKC6KBA1afgZ8eSMFnZSZ60DGcEiQ4G5dQbgD6IqSYZ
	FBscAD0U/uLPRe0g3tNRh8OMb6MV7ci0OSsKvwBH76oy2UCC8UPo0SK578ZdzJmK12wt3P
	m2uKYfiTTpQSOI2mxwznzgIukbBjDEWxSWtV+8VqFNbHD5NLaYXgUH06vkyPCKrw9E0IPR
	pJqyvXmRS3qJnUVrxbd6TYov/bPIeEksbFiM9QxCmUogLTj0BsQrwxjkyjSG7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796901958;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lewEwTVBzIHeIybVzKR+YwcoLbTfaYRlrVMz0oruN+A=;
	b=evdxe3C2W+KnIVDvgF7AOk78a8vzDOQe7iJHp889UWeRjioUdjguYWbsO6rol7FQkxC44E
	RYb81EWjbZY6ZrpBL46SoQWLj0XYlW4mxMKNL7zey43Gl7FTa/R+F94Ny/TIgG5USBgGAT
	rrXx1HWeR+h5HBsA58SG4O+k+0Ypvccuw9YxjOWD2sAfFKiThxBmLWCwj6CebgnzCzTp9O
	/9Z0cT7PEcjepWb0OUFpSaF6QHHgr3ciKsI5SztogPy1HCSsVqwfazleLzuu2Q7SNl5+Kg
	n+lS4QphtilCUD7fAbgPm9VU361PMoFFlYs7afeOQY7ji6FN9s9WnGi58UR0gQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=str@pengutronix.de smtp.mailfrom=s.trumtrar@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796901958; a=rsa-sha256;
	cv=none;
	b=HZ3Fka8S492hKbBGAXgjDtUjdJUPtn2SMhwQr3WH31SFI7RdhphdKuPbWtlrL4lPN/tZJm
	WBm94dWOB4SAPXlnxjqKNjiczi8uKoMd/C8R8ZI//aeDcwqhqxUl5FK94C3ipKC7bUdg0v
	eho8LGjJViDjcO1Qr6JSX4BxFXNNYSb21dFS+F8qUlKNAL9Hz4/CXg3sv9olsMu/3p1Glk
	1m22j/lqbfGFl2xdgbFb7KvcFcBSRdFHJU/S9+1ShMj8wA+J2k0fu88yI5z9W65ICK78rh
	R+XOR1GY1F46Q2nE5JIg4XEdG1r+Dg1/8hr2pftS9UobsWZij7Uaatlx/xslfw==
From: Steffen Trumtrar <s.trumtrar@pengutronix.de>
Date: Thu, 10 Dec 2026 12:25:23 +0100
Subject: [PATCH 03/12] filetype: detect SoCFPGA preloader images again
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-v2026-11-0-topic-socfpga-c5-pbl-xload-v1-3-51c5f0c114f3@pengutronix.de>
References: <20261210-v2026-11-0-topic-socfpga-c5-pbl-xload-v1-0-51c5f0c114f3@pengutronix.de>
In-Reply-To: <20261210-v2026-11-0-topic-socfpga-c5-pbl-xload-v1-0-51c5f0c114f3@pengutronix.de>
To: barebox@lists.infradead.org
Cc: Steffen Trumtrar <s.trumtrar@pengutronix.de>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1852;
 i=s.trumtrar@pengutronix.de; h=from:subject:message-id;
 bh=KSfh9fGICrbZLzevt+MinNbJ9eVhmVw1IMXXhSa69Ms=;
 b=owGbwMvMwCUmtVehiCsuTInxtFoSQ7ZUj7OAxnoDDad0b93H7Bzmh3Z/eWnE9Or52uPaz/fby
 Of/+vS3o5SFQYyLQVZMkUVlYQWfqMcHz8hpIlwwc1iZQIYwcHEKwEQMLRkZ9sQbNH04cTf4g/cr
 7qgKIQftttWXtO8cK9COS5u97mJAGsP/8K/yX7gSZO7F6M55euVSju9yNdFD97IrLvlM+SpT8t6
 bGQA=
X-Developer-Key: i=s.trumtrar@pengutronix.de; a=openpgp;
 fpr=24A1780E1548F0495996140A1ABD20720A5E5622
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_032601_961520_0655DF0C 
X-CRM114-Status: GOOD (  11.68  )
X-Spam-Score: -2.8 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Since commit dda64a15ea02 ("common: buffer access out-of-bounds")
    moved the check for the SoCFPGA header behind the check for the barebox ARM
    head, a preloader image built by barebox is detected as an [...] 
 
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
X-Rspamd-Queue-Id: 5410F205C64
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-64.51 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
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
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[s.trumtrar@pengutronix.de,barebox-bounces@lists.infradead.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DMARC_NA(0.00)[pengutronix.de];
	MIME_TRACE(0.00)[0:+];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	RCVD_COUNT_THREE(0.00)[3];
	RCVD_TLS_LAST(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	NEURAL_HAM(-0.00)[-1.000];
	MID_RHS_MATCH_FROM(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: a6spti1kd151gm6qggn4x6gtdocou5o8

Since commit dda64a15ea02 ("common: buffer access out-of-bounds") moved
the check for the SoCFPGA header behind the check for the barebox ARM
head, a preloader image built by barebox is detected as an ARM barebox
image: its "AS01" header at 0x40 follows the ARM head of the PBL it
wraps. So the update handlers for the preloader slots refuse it without
-f, and bootm starts it with the handler for barebox images instead of
the one for SoCFPGA preloader images.

Check for the SoCFPGA header before the ARM head again, with its own
check of the buffer size, as it needs only 0x44 bytes, not 256.

Fixes: dda64a15ea02 ("common: buffer access out-of-bounds")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Steffen Trumtrar <s.trumtrar@pengutronix.de>
---
 common/filetype.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/common/filetype.c b/common/filetype.c
index a25be6e2fc..19fd256b92 100644
--- a/common/filetype.c
+++ b/common/filetype.c
@@ -454,6 +454,13 @@ enum filetype file_detect_type(const void *_buf, size_t bufsize)
 	if (le32_to_cpu(buf[5]) == 0x504d5453)
 		return filetype_mxs_bootstream;
 
+	/*
+	 * The header of a SoCFPGA preloader ("AS01" at 0x40) follows the ARM
+	 * head of the barebox PBL it wraps, so look for it first.
+	 */
+	if (bufsize >= 0x44 && buf[16] == 0x31305341)
+		return filetype_socfpga_xload;
+
 	if (is_barebox_arm_head(_buf))
 		return filetype_arm_barebox;
 	if (buf[9] == 0x016f2818 || buf[9] == 0x18286f01)
@@ -465,9 +472,6 @@ enum filetype file_detect_type(const void *_buf, size_t bufsize)
 	if (bufsize < 256)
 		return filetype_unknown;
 
-	if (buf[16] == 0x31305341)
-		return filetype_socfpga_xload;
-
 	if (strncmp(buf8, "STM\x32", 4) == 0) {
 		if (buf8[74] == 0x01) {
 			switch(le32_to_cpu(buf[63])) {

-- 
2.56.0



