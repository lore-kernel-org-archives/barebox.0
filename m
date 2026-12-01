Delivery-date: Tue, 01 Dec 2026 14:25:08 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xYNr2-005E8B-2l
	for lore@lore.pengutronix.de;
	Tue, 01 Dec 2026 14:25:08 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 447C3200883
	for <lore@pengutronix.de>; Tue, 01 Dec 2026 14:25:04 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=TePb6D7n;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=GqrFztu1;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1")
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796131504;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=SOHr2Qwfi6V9UlTeUaJizqVjje6JsxDMmUjHm/FVgTs=;
	b=cAsEFfsljHrynCgoH65I72EWx/p4bGKAvjSwj60oLnIdSorhXMVrp7369xxtQtx9SNCwZC
	QF7YAyqxvzFHmVe9OLabFXmblWLdtdObdQ1lzTE3n2VT99M2ogOEtiXT8mB9+aKYDmhV4B
	NZuK+WDFaXEH9aEZFgjR7eK8VKbwSPYVRwLEYWsyzE8wZukbMa1F8JyPmQi8Ixbq+qq/Rg
	pNG4+qwIsoVBB/BBdty7GppxkR+xrcmLz+nU3y0PMdVx/UK4l861F+OEKuIELUuUkJLRwV
	JfblNrnDD8lyEoZ8fyGZqyEYolpTqeX/9Usx6E7+aZYetJDM7IstSLgJGJjT1g==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=TePb6D7n;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=GqrFztu1;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1")
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796131504; a=rsa-sha256;
	cv=pass;
	b=M73RV0Q2J5ZejbyF4gMkvyLSj0KnWQEVdU1WZnvkiL4IpKex2bw3inqcYEecZ++jVPGIip
	N5jfwonPeuSmeiFYyX9hcHhOhudLo0BfaOuhwpVOWF24U2+OpH7udsYTMRNCcpES0O1lPr
	dumyu1/y73ejiajXFgxS+Y1Kz7i/lR3eHt8q1kG48DKHSTGyWHzMFbYZgzJD49z2k9tqnU
	4aQAUGqnE1vM3fl3Qn2T6KIQaOIRZsnr9jtSNuWWH5Utb80/J8J+mSwuaTMGMX7/griDa7
	3SZHen0PyCeJHik5EygFfX3WkfEiUXMZY8UA/yIFA2raD6B4anL1N4/ZYPynoA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From
	:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SOHr2Qwfi6V9UlTeUaJizqVjje6JsxDMmUjHm/FVgTs=; b=TePb6D7nHKVYFI
	bdY7PlW42V+ZvwrNwqv6XGGaKwz4js8SJuHevgyFPmz8exbyOEzBHba7UmTPUHf6+rC5k6CC6rBT0
	k5PNja9XEz0+M1Q4+4ECD0dbmxHlZHyNQpKaLvp9dk0P1YJSpfgxlBHbzLhzdgYm0VYnrRK5E7JUL
	SrvydU9nYPl/P+BuKaKd6xhfUJ7BBo1pb+kaEMi0b8plLRiszeZl/zp3Jhl9PAYaPAcNccCYz7Mjh
	a9HfCya1oWOTAo8QTbqEYiu8cGZ5PAdRGwbjVXsztnEjmXeYM5sgjB8hlF1N8Ce0znDMz9wTWzzwo
	PhLYEAMBR8ja+dDflnnA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNpl-00000008FNr-43Dz;
	Tue, 01 Dec 2026 13:23:49 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNpi-00000008FMb-2KaO
	for barebox@lists.infradead.org;
	Tue, 01 Dec 2026 13:23:48 +0000
Received: from [0.0.0.0] (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: afa@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 69350201A75;
	Tue, 01 Dec 2026 14:23:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796131420;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SOHr2Qwfi6V9UlTeUaJizqVjje6JsxDMmUjHm/FVgTs=;
	b=GqrFztu1rvt9LYC/oncAcQGET1i1oxG3+65vFDdFrm4ghaMIuMtZnlTqZ2SUAihIXT9hDU
	kDFhN3Qa1wv+ZZV5e5gj8l0Z/7iZ7QIpWRHOCDO36OrAKQF2lctU990bXMvxViWoADZT3t
	YYKynwIddbOPrB0H2U6koF2dwlUXojCVYHRWMm80DTID3khwIkoVSzhm++DgnGOYIV+X6I
	tguSxejw8B5dLrIS7YVaWLTkKgOzP61N6jwaQ79kKO/jDylpmfNObI1xlQBZEmvdrR0bq7
	jogSl36WLUldDmHvkx2QuTPIn9GrnlKFEIRD1DRwD7JzMx9abVQQfTaD1oywTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796131420;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SOHr2Qwfi6V9UlTeUaJizqVjje6JsxDMmUjHm/FVgTs=;
	b=AVL6hlUobRhDnO2sc7bqp8IZ4lR5eSbxWsyOttE27KoGegyKPdq1roHJILZGJXP5W2RcXG
	QYa0oMlq+KKMS8oOuBh/lRy5R+aqBME3asbAc+LKK2nvRQISFyvvmhJJIDFU/+DKh88Kbk
	gNImvqCuceaXIx1pEDKHGIfHnduUHQRh6bcqNLav/wA16+lDL/c5KgbMy0/PcI3KE2BF0+
	wxaySf+iOn+Jjkwq8pUKC8vZq6aBtNmhCnPNzfIXyWmm8hexxiF/gviJSbjD/rz6KJs+W6
	YuGtu7+HLYqAw5OKIvIq6DvPkGSrZnUuqySprfmqgIwPBpXpQco/aJesN3Kyxg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=afa@pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796131420; a=rsa-sha256;
	cv=none;
	b=LFPLRnOURdktKCiYOizWnvVvgEe5O4ydU6T03A5hrnDtT0sNjZerSCVAUYPWktrfu3MojB
	5xBjY6z9GmKR5iMIVKqZygacMQqgnzytJQCIkP3rB65ZZtvW04Duz4zPvKUR7ZWpnW4DmL
	RUDAD7iAanBiY8maG/OcrQQcM3w9hfQNT54QD5sgEIKwG5Urc3ZaxpEitXnxWz1ueghnFk
	cMzit+0xpYenfQ8aIMTNteyNeDN2z/gsbtgaUMrhz81b7wkmcN4hn1vXHcagq4fAhhEkEi
	aLVkX/DJsUI6l4V10cWqNPGdr6YdHKMGHrYGJ5e1riDCoR9UTAFgasQSKLdi/Q==
Message-ID: <1a7fa5e2-f3b0-4438-b86d-6ed033e74f6a@pengutronix.de>
Date: Tue, 1 Dec 2026 14:23:40 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] arm: socfpga: agilex5: add SSBL verification
To: Michael Tretter <m.tretter@pengutronix.de>,
 Sascha Hauer <s.hauer@pengutronix.de>, BAREBOX <barebox@lists.infradead.org>
References: <20261201-socfpga-agilex5-verify-ssbl-v2-0-36f8f7d9a724@pengutronix.de>
 <20261201-socfpga-agilex5-verify-ssbl-v2-2-36f8f7d9a724@pengutronix.de>
Content-Language: en-US, de-DE, de-BE
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
In-Reply-To: <20261201-socfpga-agilex5-verify-ssbl-v2-2-36f8f7d9a724@pengutronix.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_052346_771421_1782B418 
X-CRM114-Status: GOOD (  36.51  )
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hello, On 12/1/26 11:37 AM, Michael Tretter wrote: > Altera
    VAB usually uses a certificate that is appended to the SSBL image > using
    the fcs_prepare [0] tool. The certificate contains a sha384 > checksum an
    [...] 
 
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
X-Stat-Signature: urotysatpxowpaamqmdcqdcsxaebecau
X-Spamd-Result: default: False [-60.61 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	KNOWN_LIST_ID(-1.00)[barebox.lists.infradead.org];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2a0a:edc0:0:900:1d::77:received,2607:7c80:54:3::133:from];
	MAILLIST(-0.20)[mailman];
	R_SPF_ALLOW(-0.20)[+mx:c];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RCVD_COUNT_THREE(0.00)[3];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FORGED_SENDER(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	DMARC_NA(0.00)[pengutronix.de];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_THREE(0.00)[3];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FORGED_SENDER_FORWARDING(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_NEQ_ENVFROM(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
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
X-Rspamd-Queue-Id: 447C3200883

Hello,

On 12/1/26 11:37 AM, Michael Tretter wrote:
> Altera VAB usually uses a certificate that is appended to the SSBL image
> using the fcs_prepare [0] tool. The certificate contains a sha384
> checksum and is signed using a key chain that ends with the root key
> that is written to the hardware.
> 
> Assume that the certificate is appended to the SSBL image. Read the
> certificate from the same flash partition as the SSBL, pass it to the
> SDM firmware for verification and check against the root key, and
> finally verify the contained checksum in barebox.
> 
> The SDM firmware returns success for the certificate verification if VAB
> is disabled. Create a dummy certificate to check if VAB boot is disabled
> and accept an unsigned SSBL in this case. If there is a valid
> certificate attached, the checksum has to match, even if VAB is
> disabled.
> 
> The implementation is a bit quirky, because
> 
> 1. it needs to deal with the broken SDM firmware behavior, which expects
>    a 32 bit word with value 0 in front of the certificate,

Where does the zero come from in the vendor software? I didn't quite
understand this.

> 
> 2. needs to walk and parse the (still untrusted) key chain to find the
>    actual size of the certificate, and
> 
> 3. I haven't found a better way if VAB is enabled than to check a dummy
>    certificate.
> 
> The VAB code could be moved to a separate module to make it available to
> other SoCFPGA platforms or to barebox proper. Since it's only used for
> SSBL verification for now and is mingled with the SSBL loading, I kept
> it in the xload code.

[snip]

> +static ssize_t vab_get_cert_size(struct vab_certificate_int *cert,
> +				 size_t size)
> +{
> +	struct {
> +		u32 magic;
> +		u32 size;
> +	} *header;
> +	ssize_t offset = 0;
> +
> +	/*
> +	 * Each element in the key chain has a header with some magic and the
> +	 * size of the element. The length of the entire key chain is attached
> +	 * to the end of the key chain. Walk the entire key chain to find the
> +	 * actual size of the key chain.
> +	 *
> +	 * Note that the header is still untrusted!

There's a number of ways for this to hang.

> +	 */
> +	while (offset < size) {
> +		header = ((void *)cert) + offset;
> +		if (header->magic == offset)
> +			break;
> +		offset += header->size;

header->size could be 0, could be not a multiple of 4 bytes, could
straddle the end, etc...

> +		if (offset < 0 || offset > size)> +			return -EINVAL;> +	}
> +
> +	return offset;
> +}
> +
> +static ssize_t agilex5_vab_read(struct pbl_bio *bio,
> +				struct vab_certificate *cert,
> +				off_t start, size_t size)
> +{
> +	ssize_t ret;
> +	struct vab_certificate_int *tmp = &(cert->cert);
> +	size_t tmp_size = size - sizeof(u32);

Are you sure the subtraction can't underflow?

> +
> +	cert->zero = 0;
> +	ret = pbl_bio_read(bio, start, tmp, tmp_size);
> +	if (ret < 0)
> +		return -EINVAL;
> +
> +	if (tmp->magic != 0x25d04e7f) {
> +		pr_err("vab cert: invalid magic 0x%x\n", tmp->magic);
> +		return -EINVAL;
> +	}
> +	if (tmp->size != sizeof(*tmp)) {
> +		pr_err("vab cert: invalid size %u", tmp->size);
> +		return -EINVAL;
> +	}
> +
> +	ret = vab_get_cert_size(tmp, tmp_size);
> +	if (ret <= 0) {
> +		pr_err("vab cert: invalid certificate chain\n");
> +		return -EINVAL;
> +	}
> +
> +	pr_info("read vab cert to %p from %lx (%zu bytes)\n",
> +		tmp, start, ret);
> +
> +	return ret + sizeof(u32);

Here we account for the extra 0 in the total size

> +}
> +
> +static ssize_t agilex5_vab_dummy(struct vab_certificate *cert)
> +{
> +	struct vab_certificate_int *tmp = &(cert->cert);
> +
> +	tmp->magic = 0x25d04e7f;
> +	tmp->size = sizeof(*tmp);
> +	tmp->version = 1;
> +	tmp->type = 6;
> +
> +	return tmp->size;

Here we don't.

> +}
> +
> +static int agilex5_vab_verify(const void *data, size_t size,
> +			      struct vab_certificate *cert)
> +{
> +	char computed_hash[SHA384_DIGEST_SIZE];
> +	char *hash = cert->cert.d.hash;
> +
> +	pbl_sha384(data, size, computed_hash);
> +
> +	return memcmp(hash, computed_hash, SHA384_DIGEST_SIZE);

This returns either 1 or -1 on error. Better pass an error code
explicitly. -EBADMSG?

> +}
> +
>  int agilex5_xload_bl33(struct pbl_bio *bio, void *bl33)
>  {
>  	ssize_t size;
> +	off_t cert_offset;
> +	ssize_t cert_size;
> +	struct vab_certificate *cert;
> +	int ret;
> +	bool skip_verify = false;
>  
>  	if (!bio) {
>  		pr_warn("source device for SSBL is not configured\n");
> @@ -70,5 +195,37 @@ int agilex5_xload_bl33(struct pbl_bio *bio, void *bl33)
>  	if (size < 0)
>  		return size;
>  
> +	/*
> +	 * The certificate is 8 byte aligned and attached to the SSBL binary.
> +	 * The certificate must not be larger than the partition and is
> +	 * usually smaller than 4K.
> +	 */
> +	size = ALIGN(size, 8);
> +	cert_offset = barebox_part->nor_offset + size;
> +	cert_size = min_t(size_t, SZ_4K, barebox_part->nor_size - size);

Are you sure the subtraction can't underflow?

> +
> +	/* Use the SDRAM behind the bl33 for the certificate */
> +	cert = bl33 + size;
> +	cert_size = agilex5_vab_read(bio, cert, cert_offset, cert_size);
> +	if (cert_size < 0) {
> +		/*
> +		 * There is no valid certificate. Generate a dummy certificate
> +		 * to ask the firmware if authentication bypass is allowed and
> +		 * skip the hash verification.
> +		 */
> +		cert_size = agilex5_vab_dummy(cert);

This suggests that the same "kind" of size is expected here, but this
omits the zero, while agilex5_vab_read() in includes it.

> +		skip_verify = true;
> +	}
> +
> +	ret = mbox_vab_src_cert(cert, cert_size);
> +	if (ret || skip_verify)
> +		return ret;
> +
> +	ret = agilex5_vab_verify(bl33, size, cert);

This is size aligned to 8 byte granularity, which would include whatever
data you would have after an unaligned SSBL.

FWIW, I want to make barebox images (at least without any SoC-specific
header) a multiple of 16 bytes in size:
https://github.com/barebox/barebox/pull/118


Cheers,
Ahmad

> +	if (ret) {
> +		pr_err("SSBL hash mismatch\n");
> +		return ret;
> +	}
> +
>  	return 0;
>  }
> 

-- 
Pengutronix e.K.                  |                             |
Steuerwalder Str. 21              | http://www.pengutronix.de/  |
31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |



