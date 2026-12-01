Delivery-date: Tue, 01 Dec 2026 11:38:56 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xYLGC-005BbA-0b
	for lore@lore.pengutronix.de;
	Tue, 01 Dec 2026 11:38:56 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id A8A392020FE
	for <lore@pengutronix.de>; Tue, 01 Dec 2026 11:38:55 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=yvmOlp+L;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=VyhQIlqq;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1")
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796121536;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=BtyRgxY7amy0w8Xw8vBJK60yvOZP3WaomgO9VT8ZwiM=;
	b=OsIUbS8jyF6J4pQmHpICy+vMBHdiIxRWgJcN8V7ogQeysZ9P+BXKWEu9Yoqp/snxpVg1nS
	wGXnzla7rhyTFAc6SyzHEM5CewTiO+pFrszReLMtI2dzJvb6jdKBNPJovTfnJ8uYmPPt1e
	9ywXRDO1SgPkeZPfga7zIvXxG03AcWHFbq79C251WFQ3pqe7CGEGEnjbTt8NcVju+aQ3Pl
	r5o11tWYZ2AzbplhnJ1QhNUOJsoVAJhIneJjOqlbEfOHtDKDYrbfUcBOjdpRk6CUBs9CRJ
	fAQTWErTXX1/fh5nKE+UmDDFBzXOcl45OzyaQicQJ+y+4uQ3OCizKosQ5uSg9Q==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=yvmOlp+L;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=VyhQIlqq;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1")
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796121536; a=rsa-sha256;
	cv=pass;
	b=GvPmumH69pKCEBR4IzRbqswzHasB8jyKKTTHYsgtCaLvkdlAuP01i6MGsdg/4clXllYCn4
	3kS9EnzHsIOXECJEhBFQQ0I3UYKP59F96TvhsRmD9vHGBZCIgY+asW15eIOyYEKU9YeC+8
	q6sWNzRSE5lgryzi9CBX16Myt45UgytAkVC9G2eWG5ITIqORY9l9jkWpKnSCkgiu7CFQW3
	h6smZoQvO5JFP05OvrIhHoRhLpnAbKroW6WSDr4X9Lp63aUlHFZ510cLz6Hmk+j4ctGVNB
	HQGUQ0CC3V9+zfJ5kpqmhzSkTfO3i++wGdeDWR3CWOEuBGFZcnxswhZ40fNhCQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BtyRgxY7amy0w8Xw8vBJK60yvOZP3WaomgO9VT8ZwiM=; b=yvmOlp+Lm2qlzu
	y516wnZ+VLRh4WjshdH25La04Gj3DU08EcYwMyQFW2r86/8VYgLuU2C4XN+S9ALewFo+dhCfkOU3R
	QGRG8LNGSYHwRRZ+xFj/GdxOMbzKu5Xpm/GG21oBzQgvIkbIcqXkthn5wVtD07cKnJYdSukfNyZ1a
	7WN677ZAV4KJPSDzNsMLy4n90Qlbj+VQkF9fASijZ2FcWnc5gzqPLPEuBNJCRxfdk2hiUNrqd54Vo
	xujRU1CKoSMMeLPYqIk3p+CkuD3T1zW3Ns11dziNqSn8x+XH7BNdk2vHXoQYhK9SXrlncP0XvTQpl
	kpzchBF7ox2HFhNooHsQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLFB-00000007QXM-3ICh;
	Tue, 01 Dec 2026 10:37:53 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLEz-00000007QUI-38nE
	for barebox@lists.infradead.org;
	Tue, 01 Dec 2026 10:37:44 +0000
Received: from drehscheibe.grey.stw.pengutronix.de (drehscheibe.grey.stw.pengutronix.de [IPv6:2a0a:edc0:0:c01:1d::a2])
	(Authenticated sender: relay-from-drehscheibe.grey.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id DCBC32020FE;
	Tue, 01 Dec 2026 11:37:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796121457;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BtyRgxY7amy0w8Xw8vBJK60yvOZP3WaomgO9VT8ZwiM=;
	b=VyhQIlqqB9xJDLeBXTL3Gy0cseLtC9+PvQNS0q+ZcYjYITFGaB4KOjL5y9MGrq525B3l2y
	ZUi9SI3xuyhdoMby5TC8bqVEZtVb0BKDBEnHWhsrqAf4faXGdA2HEHeQ3lnq6Z4I4vZ23h
	lN90fm2MWLNI4J0ZLEDdeVlUAMq9ci7tPfoJ9an9np8Ssqsn2qENVI3Yn7VsbepNr6z76D
	Jf0CrIQhFJhmD7fRjSscIKAaAjrJskTs9TnA7tNlbEaWRT/Y1BlwRXAAxoj9+MyF2Kbe4k
	3WnuZNZtKmfcQsMBj5IKFbuYdciJ0cpsvCL7Rrg55SyL40y8pGb5lVqlXn9OEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796121457;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BtyRgxY7amy0w8Xw8vBJK60yvOZP3WaomgO9VT8ZwiM=;
	b=cfGzNLXUwEEBaBgrqTHlVACfzBZBCwcxUxn3Pbjuyd9Uer1SzOrqZIedWxEEd2z6SxNogA
	lB66/713g0Z3ZzqZ+P7anU9y6JwrOW55V1YXupx4AflYmNW/G8TBXQ4BtXnhDlv3ujvg4+
	56WRYvbQxIVSVjnvVP6nMLwWJpqcvhy8S7c/j/aRWAJKKKfwbT+uKc8fVUpAsQVbn82wal
	/2hWnVeU4O52q7Y0yYCTF0ljLeOZJOx7cznAKEGdJA7kLqtLvQ6jziEaZNubJb3rnTQOIG
	YZLFObWplWzXanTlofIUlbT/cG4fvggDNj7qtSQ17+XLRmrDmteZqCUCuo2eSw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-drehscheibe.grey.stw.pengutronix.de smtp.mailfrom=m.tretter@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796121457; a=rsa-sha256;
	cv=none;
	b=gNCRb0nLIF3zh7ENn0VRjEnUJ6vcy4OSRASj1cKgeDUC9WqrqSx56hbqnJPUeWlWQH6cgf
	vzziIjZXvylFSwkRB9qRr+nKwq0yf/OZjrWRa2fEPwaf7p0uoTrngkOIf22U4RfM0wP1Dv
	egHsrIRZp03ryuSEEMts0sFqUAt1oGNbyrE31zvIbAPJT4FjUvcKyIxQJ18J47wswEJtAh
	uDmLgH3Bw6IwrLeZo0tnKRrwl9CMSWJT6GduJdTtqP1DYJCVtc4tqg3U+Vh5tLSBpIEcM6
	hT2aGZW1tdeqh9+4siNJ4rJvsMAGluhs4nGyw3kjjZ5+fknJpTDYjjFPl6Q5Lw==
Received: from dude05.red.stw.pengutronix.de ([2a0a:edc0:0:1101:1d::54])
	by drehscheibe.grey.stw.pengutronix.de with esmtp (Exim 4.96)
	(envelope-from <m.tretter@pengutronix.de>)
	id 1xYLEv-002LdU-2b;
	Tue, 01 Dec 2026 11:37:37 +0100
From: Michael Tretter <m.tretter@pengutronix.de>
Date: Tue, 01 Dec 2026 11:37:36 +0100
Subject: [PATCH v2 2/2] arm: socfpga: agilex5: add SSBL verification
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-socfpga-agilex5-verify-ssbl-v2-2-36f8f7d9a724@pengutronix.de>
References: <20261201-socfpga-agilex5-verify-ssbl-v2-0-36f8f7d9a724@pengutronix.de>
In-Reply-To: <20261201-socfpga-agilex5-verify-ssbl-v2-0-36f8f7d9a724@pengutronix.de>
To: Sascha Hauer <s.hauer@pengutronix.de>, 
 BAREBOX <barebox@lists.infradead.org>
Cc: Michael Tretter <m.tretter@pengutronix.de>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_023741_954468_5D6561EC 
X-CRM114-Status: GOOD (  25.90  )
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Altera VAB usually uses a certificate that is appended to
   the SSBL image using the fcs_prepare [0] tool. The certificate contains a
   sha384 checksum and is signed using a key chain that ends with the r [...]
    
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [185.203.200.13 listed in list.dnswl.org]
  0.0 URIBL_BLOCKED          ADMINISTRATOR NOTICE: The query to URIBL was blocked.
                             See
                             http://wiki.apache.org/spamassassin/DnsBlocklists#dnsbl-block
                              for more information.
                             [URI: pengutronix.de]
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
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
X-Stat-Signature: mmsz9wmpyaoya81bckxnzg3n46m8cefu
X-Spamd-Result: default: False [-60.81 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	BAYES_HAM(-3.00)[99.99%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	KNOWN_LIST_ID(-1.00)[barebox.lists.infradead.org];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_IN_DNSWL_MED(-0.60)[2607:7c80:54:3::133:from,2a0a:edc0:0:1101:1d::54:received,2a0a:edc0:0:c01:1d::a2:received];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RCVD_COUNT_THREE(0.00)[4];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FORGED_SENDER(0.00)[m.tretter@pengutronix.de,barebox-bounces@lists.infradead.org];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	DMARC_NA(0.00)[pengutronix.de];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_THREE(0.00)[3];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FORGED_SENDER_FORWARDING(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_NEQ_ENVFROM(0.00)[m.tretter@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	TO_DN_ALL(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	RCVD_IN_DNSWL_NONE(0.00)[185.203.200.13:received];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: A8A392020FE

Altera VAB usually uses a certificate that is appended to the SSBL image
using the fcs_prepare [0] tool. The certificate contains a sha384
checksum and is signed using a key chain that ends with the root key
that is written to the hardware.

Assume that the certificate is appended to the SSBL image. Read the
certificate from the same flash partition as the SSBL, pass it to the
SDM firmware for verification and check against the root key, and
finally verify the contained checksum in barebox.

The SDM firmware returns success for the certificate verification if VAB
is disabled. Create a dummy certificate to check if VAB boot is disabled
and accept an unsigned SSBL in this case. If there is a valid
certificate attached, the checksum has to match, even if VAB is
disabled.

The implementation is a bit quirky, because

1. it needs to deal with the broken SDM firmware behavior, which expects
   a 32 bit word with value 0 in front of the certificate,

2. needs to walk and parse the (still untrusted) key chain to find the
   actual size of the certificate, and

3. I haven't found a better way if VAB is enabled than to check a dummy
   certificate.

The VAB code could be moved to a separate module to make it available to
other SoCFPGA platforms or to barebox proper. Since it's only used for
SSBL verification for now and is mingled with the SSBL loading, I kept
it in the xload code.

[0] https://github.com/altera-fpga/libfcs

Signed-off-by: Michael Tretter <m.tretter@pengutronix.de>
---
Changes in v2:
- Skip checksum verification with dummy cert in authentication bypass mode
- Change keychain[0] to flexible array member keychain[]
---
 arch/arm/mach-socfpga/agilex5-xload.c | 157 ++++++++++++++++++++++++++++++++++
 1 file changed, 157 insertions(+)

diff --git a/arch/arm/mach-socfpga/agilex5-xload.c b/arch/arm/mach-socfpga/agilex5-xload.c
index 9e55252c04cc..f7bcb187b4de 100644
--- a/arch/arm/mach-socfpga/agilex5-xload.c
+++ b/arch/arm/mach-socfpga/agilex5-xload.c
@@ -5,6 +5,11 @@
 #include <linux/sizes.h>
 #include <mach/socfpga/generic.h>
 #include <pbl/bio.h>
+#include <mach/socfpga/mailbox_s10.h>
+#include <mach/socfpga/soc64-system-manager.h>
+
+#include <crypto/pbl-sha.h>
+#include <crypto/sha.h>
 
 static inline u32 barebox_arm_size(const char *head)
 {
@@ -52,9 +57,129 @@ static ssize_t agilex5_bl33_read(struct pbl_bio *bio, void *bl33,
 	return size;
 }
 
+struct vab_certificate_data {
+	u32 magic;
+	u32 flags;
+	u32 reserved0;
+	u32 reserved1;
+	u8 hash[SHA384_DIGEST_SIZE];
+	u32 measurement;
+	u32 reserved2;
+};
+
+struct vab_certificate_int {
+	u32 magic;
+	u32 size;
+	u32 version;
+	u32 type;
+	struct vab_certificate_data d;
+	u32 keychain[];
+};
+
+/*
+ * Use a wrapper struct that starts with a zero word to be able to pass the
+ * certificate to the SDM firmware as it. Let the code that reads the
+ * certificate deal with it to avoid a copy of the certificate.
+ */
+struct vab_certificate {
+	u32 zero;
+	struct vab_certificate_int cert;
+};
+
+static ssize_t vab_get_cert_size(struct vab_certificate_int *cert,
+				 size_t size)
+{
+	struct {
+		u32 magic;
+		u32 size;
+	} *header;
+	ssize_t offset = 0;
+
+	/*
+	 * Each element in the key chain has a header with some magic and the
+	 * size of the element. The length of the entire key chain is attached
+	 * to the end of the key chain. Walk the entire key chain to find the
+	 * actual size of the key chain.
+	 *
+	 * Note that the header is still untrusted!
+	 */
+	while (offset < size) {
+		header = ((void *)cert) + offset;
+		if (header->magic == offset)
+			break;
+		offset += header->size;
+		if (offset < 0 || offset > size)
+			return -EINVAL;
+	}
+
+	return offset;
+}
+
+static ssize_t agilex5_vab_read(struct pbl_bio *bio,
+				struct vab_certificate *cert,
+				off_t start, size_t size)
+{
+	ssize_t ret;
+	struct vab_certificate_int *tmp = &(cert->cert);
+	size_t tmp_size = size - sizeof(u32);
+
+	cert->zero = 0;
+	ret = pbl_bio_read(bio, start, tmp, tmp_size);
+	if (ret < 0)
+		return -EINVAL;
+
+	if (tmp->magic != 0x25d04e7f) {
+		pr_err("vab cert: invalid magic 0x%x\n", tmp->magic);
+		return -EINVAL;
+	}
+	if (tmp->size != sizeof(*tmp)) {
+		pr_err("vab cert: invalid size %u", tmp->size);
+		return -EINVAL;
+	}
+
+	ret = vab_get_cert_size(tmp, tmp_size);
+	if (ret <= 0) {
+		pr_err("vab cert: invalid certificate chain\n");
+		return -EINVAL;
+	}
+
+	pr_info("read vab cert to %p from %lx (%zu bytes)\n",
+		tmp, start, ret);
+
+	return ret + sizeof(u32);
+}
+
+static ssize_t agilex5_vab_dummy(struct vab_certificate *cert)
+{
+	struct vab_certificate_int *tmp = &(cert->cert);
+
+	tmp->magic = 0x25d04e7f;
+	tmp->size = sizeof(*tmp);
+	tmp->version = 1;
+	tmp->type = 6;
+
+	return tmp->size;
+}
+
+static int agilex5_vab_verify(const void *data, size_t size,
+			      struct vab_certificate *cert)
+{
+	char computed_hash[SHA384_DIGEST_SIZE];
+	char *hash = cert->cert.d.hash;
+
+	pbl_sha384(data, size, computed_hash);
+
+	return memcmp(hash, computed_hash, SHA384_DIGEST_SIZE);
+}
+
 int agilex5_xload_bl33(struct pbl_bio *bio, void *bl33)
 {
 	ssize_t size;
+	off_t cert_offset;
+	ssize_t cert_size;
+	struct vab_certificate *cert;
+	int ret;
+	bool skip_verify = false;
 
 	if (!bio) {
 		pr_warn("source device for SSBL is not configured\n");
@@ -70,5 +195,37 @@ int agilex5_xload_bl33(struct pbl_bio *bio, void *bl33)
 	if (size < 0)
 		return size;
 
+	/*
+	 * The certificate is 8 byte aligned and attached to the SSBL binary.
+	 * The certificate must not be larger than the partition and is
+	 * usually smaller than 4K.
+	 */
+	size = ALIGN(size, 8);
+	cert_offset = barebox_part->nor_offset + size;
+	cert_size = min_t(size_t, SZ_4K, barebox_part->nor_size - size);
+
+	/* Use the SDRAM behind the bl33 for the certificate */
+	cert = bl33 + size;
+	cert_size = agilex5_vab_read(bio, cert, cert_offset, cert_size);
+	if (cert_size < 0) {
+		/*
+		 * There is no valid certificate. Generate a dummy certificate
+		 * to ask the firmware if authentication bypass is allowed and
+		 * skip the hash verification.
+		 */
+		cert_size = agilex5_vab_dummy(cert);
+		skip_verify = true;
+	}
+
+	ret = mbox_vab_src_cert(cert, cert_size);
+	if (ret || skip_verify)
+		return ret;
+
+	ret = agilex5_vab_verify(bl33, size, cert);
+	if (ret) {
+		pr_err("SSBL hash mismatch\n");
+		return ret;
+	}
+
 	return 0;
 }

-- 
2.47.3



