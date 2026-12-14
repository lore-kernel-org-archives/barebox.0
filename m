Delivery-date: Mon, 14 Dec 2026 13:36:03 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xd5Hf-001t9e-2V
	for lore@lore.pengutronix.de;
	Mon, 14 Dec 2026 13:36:03 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id DA46F2021DB
	for <lore@pengutronix.de>; Mon, 14 Dec 2026 13:36:02 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="vu1u/gza";
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=ZLgeoCbu;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797251763;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=LtrZy0MF8Vgrl5D4wxAIxzjSf99333BbTI7htb0KVBY=;
	b=fhGjCc7phJApTXt3ttz+o/gEMeG4kN0BzkumO5xmmjg7P915TqA/PW78nhOaG5+/zDGveo
	6pZ4hmlMb35t4dhtEpsXpgrq598MKmmEpbrqQlpi8XXqUrWoWdW9utXrU5ecGTDKP2o14Z
	6Z7iHxo1j5XqQbgAU7jVZkvqjmGFD3hh+35y8+g+mS2XmhywikcRrt3U1psSMIcrrXWYQE
	8RCgd01j4scGNHBMXxLDjnN8te+vP6HGsmzCrCDsBrTia/DWSfDlmgT11M5FzzkdPeaESZ
	e/ASiNSBk4B1CoJnP9XVp8ymqWm0CDsTAIav7JVxgvFVH1/6/Kj91KrPmmvq7A==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="vu1u/gza";
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=ZLgeoCbu;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797251763; a=rsa-sha256;
	cv=pass;
	b=gPHr0aPTgwx7H6+emQpTBEfnVv2sKOVYd0i84/rTnjAbcH/6gxUQXZPAVoXdDYJXtxTeC3
	rL3Clsa5eC383wkIV078q/GJudZZfSkEBNQixFkyx7su50qrUdv1xNO7x+KY/8biHhMe93
	L7wJQ+ZI+5DphnOcc2d+o31KHHrbfcJf0Rp60pmBGWehpbnuRtMicJRafjqJSOU/3Xj+id
	SlN4gvY7snYypO6HEbfoQgdfM3UBUxBJ7da+NJ/6OHGTagAU5oAfoaQZFEEd8Vd9giXEiv
	2CrV/Zch0VbEsKj9IGaLEWcTfCCqcFme62uqp8eEkCtpQNESZ+QYYgz3Ygn5tg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LtrZy0MF8Vgrl5D4wxAIxzjSf99333BbTI7htb0KVBY=; b=vu1u/gza210qmU
	ryxWKvqpjJpX9LCgHnN7Z7XH9CGo2io9vkMUavBVClTg61IExT7Pvmypk7BUhA0e0u05HzR7tJZdt
	nS3PY/mxexbUlN7SgtdjT63zXwaxUfqczhFUz7Cl4oMldz1tCcsp69Es4KVVYFNCMTrM5eJOIY8y8
	6sAxKX/Daub0hzz+YccvfInStbR9d+u9dtnMFViXe6552EhZuI+Z+rFizVbE9+YXqngFnMN9x0aCz
	laRQktygvF+SVuaJ5N3B3NkUSVHw5l5yBtwIV27DP/eoQ2jH5g35Xno24Uw9VJQS0kd11BHfFDm3F
	IGvd9C1imz23V28gNYuw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5GU-00000007Uul-1KZu;
	Mon, 14 Dec 2026 12:34:50 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5GQ-00000007UuB-2PZM
	for barebox@lists.infradead.org;
	Mon, 14 Dec 2026 12:34:48 +0000
Received: from [0.0.0.0] (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: afa@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 807A8201EB5;
	Mon, 14 Dec 2026 13:34:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797251684;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LtrZy0MF8Vgrl5D4wxAIxzjSf99333BbTI7htb0KVBY=;
	b=ZLgeoCbuWEkoLb4xctdanJ8V+h93NDDmN1RgnUqfOVKd75nJSKXfD1Qf+VmGnrVUSheFDp
	aMML02CeMRZewlUe6jtG3kAGY0+WtWxPrt6AFQRfKZrcpLKRW7//QeOXgbyLzB81VfvWdO
	qJhQKhIjHlbMdyVqC4Vb7gQBpEfIqGFnOPuB1B40ZDmsPuH2mHiZ+AgI5usaQlNLzIKNTJ
	zGw++dh/0+lHqf8KkCTxp8hRlKXBlFnRj/z7vxwbH0P6CZYViaOgptMw1twiwuykcWJieI
	l0zfviPYzekggUjA4L1xzgP8DyKAF3b4/7EpokIk3UIeU2/2NbuyJSdYyxXcag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797251684;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LtrZy0MF8Vgrl5D4wxAIxzjSf99333BbTI7htb0KVBY=;
	b=NOs2k9n0WIR2JxE9ztc2a3s5v82+1U7+D8oaKNjTFHG3SSUvkwx9pyf+9/derSVRFQQBPp
	bresJGmxswA/HQwRPdeFHcnCe8MYHOgUwPm893+mTb76LNVT7o5ykrHAMqz/B7HQB5p0c3
	KnCqgrnzBYoJpnUNvNDrokZl2FBvSaTeI4ntP2OGblTLXgk0al3+XbUBLknb1oZphjJUFD
	TfAkZuakGvahKJLhKrqSNn/wbPsR25ivFFzEwfzCSHHptNAopE/RCwzGFo13LcR9tvKHTN
	+dEXti+UveAad9pEaUjP91Uvlm3JS++ao28A8MDA/M2si/m1wVskCzUNzP/Tbw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=afa@pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797251684; a=rsa-sha256;
	cv=none;
	b=fUJFHflYc3l19heNxL4EbJyMLAC9IxDK3wX+5pqmCmyo6dgVd9N7O+d+nL+5w9ex7hyvpH
	qIw7MH7KqHEINBMJ6PVWCPkJEX5u4FMad4OzNsqeKcw3qbokMZNROlVzF799ARmOceJPjK
	Gel15NuZv8Zv0TDXLxdNVtNbAeiTo7YMwzjXje4MTespT7TBNcQJW+U78KLjtn1+yMsGBn
	QR5uDddOErzt6epbcrht92uQCqLziDVdrg8FfVpAHdh3Lqt5wQTGAf5pEHGSOyQJ9x0nz5
	E0Om0XZUQOtK92ZfXiF+4b5W3tiLKmr2zxeEW/Nl2OoIIoOeyJU2fk4xcTZqlg==
Message-ID: <d13759f9-4d16-4894-a3eb-7d91c52fdb5e@pengutronix.de>
Date: Mon, 14 Dec 2026 13:34:44 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 08/14] efi: loader: verify Authenticode signatures
 against built-in keys
To: SCHNEIDER Johannes <johannes.schneider@leica-geosystems.com>,
 "barebox@lists.infradead.org" <barebox@lists.infradead.org>
Cc: Marco Felsch <m.felsch@pengutronix.de>
References: <20261004011958.3255011-1-johannes.schneider@leica-geosystems.com>
 <20261004011958.3255011-9-johannes.schneider@leica-geosystems.com>
 <753fb66f-fe0c-453b-8508-a8ab85d44d90@pengutronix.de>
 <GVXPR06MB1100354BC97448B00F0E57E1BBC962@GVXPR06MB11003.eurprd06.prod.outlook.com>
 <GVXPR06MB11003E4721599BE54F1278DDFBC932@GVXPR06MB11003.eurprd06.prod.outlook.com>
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
Content-Language: en-US, de-DE, de-BE
In-Reply-To: <GVXPR06MB11003E4721599BE54F1278DDFBC932@GVXPR06MB11003.eurprd06.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_043446_932364_8A3EACAD 
X-CRM114-Status: GOOD (  26.13  )
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hello Johannes, On 10/9/26 2:07 AM, SCHNEIDER Johannes wrote:
    >> thanks for the pointer! you picked up the one patch i was least confident
    about :-D >> >> i (or we ;-) where contemplating importing the linux kernel
    c [...] 
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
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
X-Rspamd-Queue-Id: DA46F2021DB
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-64.61 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2607:7c80:54:3::133:from,2a0a:edc0:0:900:1d::77:received];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	TO_DN_SOME(0.00)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DMARC_NA(0.00)[pengutronix.de];
	TO_DN_EQ_ADDR_SOME(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	FORGED_SENDER(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	RCPT_COUNT_THREE(0.00)[3];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FORGED_SENDER_FORWARDING(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_NEQ_ENVFROM(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: r9epiepez6jhzj7877hrd8rnzomc7uss

Hello Johannes,

On 10/9/26 2:07 AM, SCHNEIDER Johannes wrote:
>> thanks for the pointer! you picked up the one patch i was least confident about :-D
>>
>> i (or we ;-) where contemplating importing the linux kernel code here ... but
>> that would have pulled in lots of other/related parts
>>
>> -> taking a look at mbedTLS instead.... so expect a v2,
>> any other things that caught your eye and {c,s}hould be reworked?
>>
> 
> u-boot also imports mbetls - but:
> 1 has an older 3.6.0 version :-(
> see: u-boot/lib/mbedtls/external/mbedtls/include/mbedtls/build_info.h
> 2 has patches ontop, to get the needed authenticode support
> which is still a PR into upstream mbedtls: #9001 [1]

Thanks for pointing that out.

> I would propose importing mbedtls first, then porting over the
> pkcs7/authenticode patches, and afterward reworking/resuming this
> => so three separate, but order dependent patch-series - would that be OK?

Having to patch mbedtls kinda defeats the point of using it in the first
place: Easier updating of the crypto code...

> about actually importing mbedtls into barebox: shall this go over the
> mailinglist - which will be rather large patch series - or are there
> alternate routes open for you maintainers?

You can open a pull request on Github. Now that you mention though that
mbedTLS doesn't bring the needed support, I am not as sure as I were
before that this is the best way to go.

If you are willing to pursue this, I would appreciate a comparison of
the options we have. Off the top of my mind that would be porting the
PKCS#7 parser from Linux, mbedTLS with additional PKCS#7 features (do we
need to patch mbedTLS for that or could they live in barebox tree?) and
perhaps rust's authenticode crate? What else?

Cheers,
Ahmad

> 
> 
> gruß
> Johannes
> 
> 
> Link: https://github.com/Mbed-TLS/mbedtls/pull/9001
> 
>>
>>
>>
>>> Cheers,
>>> Ahmad
>>>
>>>>
>>>> Assisted-by: Claude:claude-opus-5-5
>>>> Signed-off-by: Johannes Schneider <johannes.schneider@leica-geosystems.com>
>>>> ---
>>>>  efi/loader/Kconfig                |  16 ++
>>>>  efi/loader/Makefile               |   1 +
>>>>  efi/loader/authenticode.c         | 435 ++++++++++++++++++++++++++++++
>>>>  include/efi/loader/authenticode.h |   9 +
>>>>  4 files changed, 461 insertions(+)
>>>>  create mode 100644 efi/loader/authenticode.c
>>>>  create mode 100644 include/efi/loader/authenticode.h
>>>>
>>>> diff --git a/efi/loader/Kconfig b/efi/loader/Kconfig
>>>> index 5692e54ebe..4099da0689 100644
>>>> --- a/efi/loader/Kconfig
>>>> +++ b/efi/loader/Kconfig
>>>> @@ -24,6 +24,22 @@ config EFI_LOADER_DEBUG_SUPPORT
>>>>  config EFI_LOADER_SECURE_BOOT
>>>>       bool
>>>>
>>>> +config EFI_LOADER_AUTHENTICODE
>>>> +     bool "Verify Authenticode signatures of booted EFI images"
>>>> +     depends on CRYPTO_BUILTIN_KEYS && HAVE_DIGEST_SHA256
>>>> +     select CRYPTO_RSA
>>>> +     help
>>>> +       Verify the Authenticode (PKCS#7, SHA-256, RSA) signature of an EFI
>>>> +       image booted with bootm against the keys compiled into the "efi"
>>>> +       keyring (CONFIG_CRYPTO_PUBLIC_KEYS, keyring=efi). With signed images
>>>> +       forced, an EFI image then boots only if one of those keys verifies
>>>> +       it, the same way a FIT image must carry a valid signature.
>>>> +
>>>> +       X.509 certificates in the signature are not evaluated: trust is
>>>> +       anchored in the keyring. barebox does not report UEFI Secure Boot
>>>> +       to the payload, so a UKI keeps taking its command line from
>>>> +       barebox.
>>>> +
>>>>  menu "UEFI services"
>>>>
>>>>  config EFI_LOADER_GET_TIME
>>>> diff --git a/efi/loader/Makefile b/efi/loader/Makefile
>>>> index 24850e87b1..775014dc22 100644
>>>> --- a/efi/loader/Makefile
>>>> +++ b/efi/loader/Makefile
>>>> @@ -14,6 +14,7 @@ obj-y += boot.o
>>>>  obj-y += runtime.o
>>>>  obj-y += setup.o
>>>>  obj-y += watchdog.o
>>>> +obj-$(CONFIG_EFI_LOADER_AUTHENTICODE) += authenticode.o
>>>>  obj-y += loadopts.o
>>>>  obj-y += efi_var_common.o
>>>>  obj-y += efi_variable.o
>>>> diff --git a/efi/loader/authenticode.c b/efi/loader/authenticode.c
>>>> new file mode 100644
>>>> index 0000000000..36e5a46fc6
>>>> --- /dev/null
>>>> +++ b/efi/loader/authenticode.c
>>>> @@ -0,0 +1,435 @@
>>>> +// SPDX-License-Identifier: GPL-2.0-only
>>>> +/*
>>>> + * Authenticode verification of PE images against barebox built-in keys:
>>>> + * one signer, SHA-256 and RSA, the certificates in the signature are ignored
>>>> + */
>>>> +
>>>> +#define pr_fmt(fmt) "efi-loader: authenticode: " fmt
>>>> +
>>>> +#include <common.h>
>>>> +#include <digest.h>
>>>> +#include <crypto/sha.h>
>>>> +#include <malloc.h>
>>>> +#include <crypto/public_key.h>
>>>> +#include <efi/loader/pe.h>
>>>> +#include <efi/loader/authenticode.h>
>>>> +#include <efi/error.h>
>>>> +#include <pe.h>
>>>> +
>>>> +struct der {
>>>> +     const u8 *p;
>>>> +     const u8 *end;
>>>> +};
>>>> +
>>>> +struct der_elem {
>>>> +     u8 tag;
>>>> +     const u8 *start;        /* tag byte */
>>>> +     const u8 *val;
>>>> +     size_t len;
>>>> +     size_t total;           /* tag + length + value */
>>>> +};
>>>> +
>>>> +#define DER_INTEGER  0x02
>>>> +#define DER_OCTET    0x04
>>>> +#define DER_OID              0x06
>>>> +#define DER_SEQ              0x30
>>>> +#define DER_SET              0x31
>>>> +#define DER_CTX0     0xa0
>>>> +#define DER_CTX1     0xa1
>>>> +
>>>> +static const u8 oid_signed_data[] = { 0x2a, 0x86, 0x48, 0x86, 0xf7, 0x0d, 0x01, 0x07, 0x02 };
>>>> +static const u8 oid_spc_indirect_data[] = {
>>>> +     0x2b, 0x06, 0x01, 0x04, 0x01, 0x82, 0x37, 0x02, 0x01, 0x04
>>>> +};
>>>> +static const u8 oid_sha256[] = { 0x60, 0x86, 0x48, 0x01, 0x65, 0x03, 0x04, 0x02, 0x01 };
>>>> +static const u8 oid_content_type[] = { 0x2a, 0x86, 0x48, 0x86, 0xf7, 0x0d, 0x01, 0x09, 0x03 };
>>>> +static const u8 oid_message_digest[] = { 0x2a, 0x86, 0x48, 0x86, 0xf7, 0x0d, 0x01, 0x09, 0x04 };
>>>> +
>>>> +static int der_next(struct der *d, struct der_elem *e)
>>>> +{
>>>> +     const u8 *p = d->p;
>>>> +     size_t len, n;
>>>> +
>>>> +     if (d->end - p < 2)
>>>> +             return -EBADMSG;
>>>> +
>>>> +     e->start = p;
>>>> +     e->tag = *p++;
>>>> +     if ((e->tag & 0x1f) == 0x1f)
>>>> +             return -EBADMSG;
>>>> +
>>>> +     len = *p++;
>>>> +     if (len & 0x80) {
>>>> +             n = len & 0x7f;
>>>> +             if (!n || n > 4 || d->end - p < n)
>>>> +                     return -EBADMSG;
>>>> +             len = 0;
>>>> +             while (n--)
>>>> +                     len = (len << 8) | *p++;
>>>> +     }
>>>> +
>>>> +     if (d->end - p < len)
>>>> +             return -EBADMSG;
>>>> +
>>>> +     e->val = p;
>>>> +     e->len = len;
>>>> +     e->total = p + len - e->start;
>>>> +     d->p = p + len;
>>>> +
>>>> +     return 0;
>>>> +}
>>>> +
>>>> +static int der_expect(struct der *d, u8 tag, struct der_elem *e)
>>>> +{
>>>> +     int ret = der_next(d, e);
>>>> +
>>>> +     if (ret)
>>>> +             return ret;
>>>> +
>>>> +     return e->tag == tag ? 0 : -EBADMSG;
>>>> +}
>>>> +
>>>> +static struct der der_enter(const struct der_elem *e)
>>>> +{
>>>> +     return (struct der) { .p = e->val, .end = e->val + e->len };
>>>> +}
>>>> +
>>>> +static bool der_oid_is(const struct der_elem *e, const u8 *oid, size_t len)
>>>> +{
>>>> +     return e->tag == DER_OID && e->len == len && !memcmp(e->val, oid, len);
>>>> +}
>>>> +
>>>> +/* AlgorithmIdentifier ::= SEQUENCE { OID, parameters OPTIONAL } */
>>>> +static int der_expect_sha256(struct der *d)
>>>> +{
>>>> +     struct der_elem seq, oid;
>>>> +     struct der in;
>>>> +     int ret;
>>>> +
>>>> +     ret = der_expect(d, DER_SEQ, &seq);
>>>> +     if (ret)
>>>> +             return ret;
>>>> +
>>>> +     in = der_enter(&seq);
>>>> +     ret = der_expect(&in, DER_OID, &oid);
>>>> +     if (ret)
>>>> +             return ret;
>>>> +
>>>> +     return der_oid_is(&oid, oid_sha256, sizeof(oid_sha256)) ? 0 : -EOPNOTSUPP;
>>>> +}
>>>> +
>>>> +struct authenticode {
>>>> +     const u8 *pe_digest;    /* SpcIndirectDataContent.messageDigest */
>>>> +     const u8 *spc;          /* SpcIndirectDataContent content octets */
>>>> +     size_t spc_len;
>>>> +     const u8 *attrs;        /* [0] IMPLICIT authenticatedAttributes */
>>>> +     size_t attrs_len;
>>>> +     const u8 *attr_digest;  /* messageDigest attribute value */
>>>> +     bool attr_content_type_ok;
>>>> +     const u8 *sig;
>>>> +     size_t sig_len;
>>>> +};
>>>> +
>>>> +static int authenticode_parse_attrs(struct authenticode *a,
>>>> +                                 const struct der_elem *attrs)
>>>> +{
>>>> +     struct der in = der_enter(attrs);
>>>> +     struct der_elem attr, oid, set, val;
>>>> +     struct der ain, sin;
>>>> +     int ret;
>>>> +
>>>> +     while (in.p < in.end) {
>>>> +             ret = der_expect(&in, DER_SEQ, &attr);
>>>> +             if (ret)
>>>> +                     return ret;
>>>> +
>>>> +             ain = der_enter(&attr);
>>>> +             ret = der_expect(&ain, DER_OID, &oid);
>>>> +             if (ret)
>>>> +                     return ret;
>>>> +             ret = der_expect(&ain, DER_SET, &set);
>>>> +             if (ret)
>>>> +                     return ret;
>>>> +             sin = der_enter(&set);
>>>> +
>>>> +             if (der_oid_is(&oid, oid_message_digest, sizeof(oid_message_digest))) {
>>>> +                     ret = der_expect(&sin, DER_OCTET, &val);
>>>> +                     if (ret || val.len != SHA256_DIGEST_SIZE)
>>>> +                             return -EBADMSG;
>>>> +                     a->attr_digest = val.val;
>>>> +             } else if (der_oid_is(&oid, oid_content_type, sizeof(oid_content_type))) {
>>>> +                     ret = der_expect(&sin, DER_OID, &val);
>>>> +                     if (ret)
>>>> +                             return ret;
>>>> +                     a->attr_content_type_ok =
>>>> +                             der_oid_is(&val, oid_spc_indirect_data,
>>>> +                                        sizeof(oid_spc_indirect_data));
>>>> +             }
>>>> +     }
>>>> +
>>>> +     return a->attr_digest ? 0 : -EBADMSG;
>>>> +}
>>>> +
>>>> +static int authenticode_parse(struct authenticode *a, const void *buf, size_t len)
>>>> +{
>>>> +     struct der d = { .p = buf, .end = (const u8 *)buf + len };
>>>> +     struct der_elem e, ci, sd, spc, dinfo, si;
>>>> +     struct der in, sdin, ciin, spcin, dinin, siin;
>>>> +     int ret;
>>>> +
>>>> +     /* ContentInfo ::= SEQUENCE { contentType, [0] EXPLICIT content } */
>>>> +     ret = der_expect(&d, DER_SEQ, &ci);
>>>> +     if (ret)
>>>> +             return ret;
>>>> +     in = der_enter(&ci);
>>>> +     ret = der_expect(&in, DER_OID, &e);
>>>> +     if (ret)
>>>> +             return ret;
>>>> +     if (!der_oid_is(&e, oid_signed_data, sizeof(oid_signed_data)))
>>>> +             return -EBADMSG;
>>>> +     ret = der_expect(&in, DER_CTX0, &e);
>>>> +     if (ret)
>>>> +             return ret;
>>>> +     in = der_enter(&e);
>>>> +
>>>> +     /* SignedData ::= SEQUENCE { version, digestAlgorithms, contentInfo, ... } */
>>>> +     ret = der_expect(&in, DER_SEQ, &sd);
>>>> +     if (ret)
>>>> +             return ret;
>>>> +     sdin = der_enter(&sd);
>>>> +     ret = der_expect(&sdin, DER_INTEGER, &e);
>>>> +     if (ret)
>>>> +             return ret;
>>>> +     ret = der_expect(&sdin, DER_SET, &e);
>>>> +     if (ret)
>>>> +             return ret;
>>>> +
>>>> +     /* contentInfo: SPC_INDIRECT_DATA carrying the PE image digest */
>>>> +     ret = der_expect(&sdin, DER_SEQ, &e);
>>>> +     if (ret)
>>>> +             return ret;
>>>> +     ciin = der_enter(&e);
>>>> +     ret = der_expect(&ciin, DER_OID, &e);
>>>> +     if (ret)
>>>> +             return ret;
>>>> +     if (!der_oid_is(&e, oid_spc_indirect_data, sizeof(oid_spc_indirect_data)))
>>>> +             return -EBADMSG;
>>>> +     ret = der_expect(&ciin, DER_CTX0, &e);
>>>> +     if (ret)
>>>> +             return ret;
>>>> +     ciin = der_enter(&e);
>>>> +     ret = der_expect(&ciin, DER_SEQ, &spc);
>>>> +     if (ret)
>>>> +             return ret;
>>>> +     a->spc = spc.val;
>>>> +     a->spc_len = spc.len;
>>>> +
>>>> +     spcin = der_enter(&spc);
>>>> +     ret = der_expect(&spcin, DER_SEQ, &e);  /* SpcAttributeTypeAndOptionalValue */
>>>> +     if (ret)
>>>> +             return ret;
>>>> +     ret = der_expect(&spcin, DER_SEQ, &dinfo);      /* DigestInfo */
>>>> +     if (ret)
>>>> +             return ret;
>>>> +     dinin = der_enter(&dinfo);
>>>> +     ret = der_expect_sha256(&dinin);
>>>> +     if (ret)
>>>> +             return ret;
>>>> +     ret = der_expect(&dinin, DER_OCTET, &e);
>>>> +     if (ret || e.len != SHA256_DIGEST_SIZE)
>>>> +             return -EBADMSG;
>>>> +     a->pe_digest = e.val;
>>>> +
>>>> +     /* skip optional certificates [0] and crls [1] */
>>>> +     do {
>>>> +             ret = der_next(&sdin, &e);
>>>> +             if (ret)
>>>> +                     return ret;
>>>> +     } while (e.tag == DER_CTX0 || e.tag == DER_CTX1);
>>>> +
>>>> +     if (e.tag != DER_SET)
>>>> +             return -EBADMSG;
>>>> +
>>>> +     /* first SignerInfo only */
>>>> +     in = der_enter(&e);
>>>> +     ret = der_expect(&in, DER_SEQ, &si);
>>>> +     if (ret)
>>>> +             return ret;
>>>> +     siin = der_enter(&si);
>>>> +     ret = der_expect(&siin, DER_INTEGER, &e);
>>>> +     if (ret)
>>>> +             return ret;
>>>> +     ret = der_expect(&siin, DER_SEQ, &e);   /* issuerAndSerialNumber */
>>>> +     if (ret)
>>>> +             return ret;
>>>> +     ret = der_expect_sha256(&siin);
>>>> +     if (ret)
>>>> +             return ret;
>>>> +
>>>> +     ret = der_expect(&siin, DER_CTX0, &e);
>>>> +     if (ret)
>>>> +             return ret;
>>>> +     a->attrs = e.start;
>>>> +     a->attrs_len = e.total;
>>>> +     ret = authenticode_parse_attrs(a, &e);
>>>> +     if (ret)
>>>> +             return ret;
>>>> +
>>>> +     ret = der_expect(&siin, DER_SEQ, &e);   /* digestEncryptionAlgorithm */
>>>> +     if (ret)
>>>> +             return ret;
>>>> +     ret = der_expect(&siin, DER_OCTET, &e);
>>>> +     if (ret)
>>>> +             return ret;
>>>> +     a->sig = e.val;
>>>> +     a->sig_len = e.len;
>>>> +
>>>> +     return 0;
>>>> +}
>>>> +
>>>> +static int sha256_regions(const struct efi_image_regions *regs, u8 *out)
>>>> +{
>>>> +     struct digest *d = digest_alloc_by_algo(HASH_ALGO_SHA256);
>>>> +     int i, ret;
>>>> +
>>>> +     if (!d)
>>>> +             return -EOPNOTSUPP;
>>>> +
>>>> +     ret = digest_init(d);
>>>> +     for (i = 0; !ret && i < regs->num; i++)
>>>> +             ret = digest_update(d, regs->reg[i].data, regs->reg[i].size);
>>>> +     if (!ret)
>>>> +             ret = digest_final(d, out);
>>>> +
>>>> +     digest_free(d);
>>>> +     return ret;
>>>> +}
>>>> +
>>>> +static int sha256_buf(const void *buf, size_t len, u8 *out)
>>>> +{
>>>> +     struct digest *d = digest_alloc_by_algo(HASH_ALGO_SHA256);
>>>> +     int ret;
>>>> +
>>>> +     if (!d)
>>>> +             return -EOPNOTSUPP;
>>>> +
>>>> +     ret = digest_digest(d, buf, len, out);
>>>> +     digest_free(d);
>>>> +     return ret;
>>>> +}
>>>> +
>>>> +/* The signature covers the attributes DER-encoded as SET OF, not as [0] */
>>>> +static int sha256_attrs(const struct authenticode *a, u8 *out)
>>>> +{
>>>> +     struct digest *d = digest_alloc_by_algo(HASH_ALGO_SHA256);
>>>> +     const u8 set_tag = DER_SET;
>>>> +     int ret;
>>>> +
>>>> +     if (!d)
>>>> +             return -EOPNOTSUPP;
>>>> +
>>>> +     ret = digest_init(d);
>>>> +     if (!ret)
>>>> +             ret = digest_update(d, &set_tag, 1);
>>>> +     if (!ret)
>>>> +             ret = digest_update(d, a->attrs + 1, a->attrs_len - 1);
>>>> +     if (!ret)
>>>> +             ret = digest_final(d, out);
>>>> +
>>>> +     digest_free(d);
>>>> +     return ret;
>>>> +}
>>>> +
>>>> +/**
>>>> + * efi_authenticode_verify() - verify a PE image's Authenticode signature
>>>> + * @efi:     PE image
>>>> + * @len:     exact size of the image, see efi_pe_file_size()
>>>> + * @keyring: barebox keyring holding the trusted keys
>>>> + *
>>>> + * Return: 0 if the image is signed by a key in @keyring, negative error code
>>>> + * otherwise.
>>>> + */
>>>> +int efi_authenticode_verify(void *efi, size_t len, const char *keyring)
>>>> +{
>>>> +     struct efi_image_regions *regs = NULL;
>>>> +     const struct public_key *key;
>>>> +     struct authenticode a = {};
>>>> +     WIN_CERTIFICATE *wincert;
>>>> +     size_t auth_len;
>>>> +     u8 pe_hash[SHA256_DIGEST_SIZE], hash[SHA256_DIGEST_SIZE];
>>>> +     const struct keyring *kr;
>>>> +     int ret;
>>>> +
>>>> +     if (!efi_image_parse(efi, len, &regs, &wincert, &auth_len))
>>>> +             return -EBADMSG;
>>>> +
>>>> +     if (!wincert) {
>>>> +             pr_err("image is not signed\n");
>>>> +             ret = -ENOKEY;
>>>> +             goto out;
>>>> +     }
>>>> +
>>>> +     if (wincert->dwLength > auth_len || wincert->dwLength <= sizeof(*wincert) ||
>>>> +         wincert->wRevision != WIN_CERT_REVISION_2_0 ||
>>>> +         wincert->wCertificateType != WIN_CERT_TYPE_PKCS_SIGNED_DATA) {
>>>> +             pr_err("unsupported certificate table entry\n");
>>>> +             ret = -EBADMSG;
>>>> +             goto out;
>>>> +     }
>>>> +
>>>> +     ret = authenticode_parse(&a, wincert + 1, wincert->dwLength - sizeof(*wincert));
>>>> +     if (ret) {
>>>> +             pr_err("cannot parse signature: %pe\n", ERR_PTR(ret));
>>>> +             goto out;
>>>> +     }
>>>> +
>>>> +     if (!a.attr_content_type_ok) {
>>>> +             pr_err("signed content is not SpcIndirectDataContent\n");
>>>> +             ret = -EBADMSG;
>>>> +             goto out;
>>>> +     }
>>>> +
>>>> +     ret = sha256_regions(regs, pe_hash);
>>>> +     if (ret)
>>>> +             goto out;
>>>> +     if (memcmp(pe_hash, a.pe_digest, sizeof(pe_hash))) {
>>>> +             pr_err("image digest mismatch\n");
>>>> +             ret = -EBADMSG;
>>>> +             goto out;
>>>> +     }
>>>> +
>>>> +     ret = sha256_buf(a.spc, a.spc_len, hash);
>>>> +     if (ret)
>>>> +             goto out;
>>>> +     if (memcmp(hash, a.attr_digest, sizeof(hash))) {
>>>> +             pr_err("signed attributes do not match the content\n");
>>>> +             ret = -EBADMSG;
>>>> +             goto out;
>>>> +     }
>>>> +
>>>> +     ret = sha256_attrs(&a, hash);
>>>> +     if (ret)
>>>> +             goto out;
>>>> +
>>>> +     kr = keyring_find(keyring);
>>>> +     if (!kr) {
>>>> +             pr_err("keyring '%s' not registered\n", keyring);
>>>> +             ret = -ENOKEY;
>>>> +             goto out;
>>>> +     }
>>>> +
>>>> +     ret = -ENOKEY;
>>>> +     for_each_key_in_keyring(key, kr) {
>>>> +             if (!public_key_verify(key, a.sig, a.sig_len, hash, HASH_ALGO_SHA256)) {
>>>> +                     pr_info("verified with key '%s'\n", key->key_name_hint ?: "?");
>>>> +                     ret = 0;
>>>> +                     break;
>>>> +             }
>>>> +     }
>>>> +
>>>> +     if (ret)
>>>> +             pr_err("no key in keyring '%s' verifies the signature\n", keyring);
>>>> +out:
>>>> +     free(regs);
>>>> +     return ret;
>>>> +}
>>>> diff --git a/include/efi/loader/authenticode.h b/include/efi/loader/authenticode.h
>>>> new file mode 100644
>>>> index 0000000000..24c46ca7cf
>>>> --- /dev/null
>>>> +++ b/include/efi/loader/authenticode.h
>>>> @@ -0,0 +1,9 @@
>>>> +/* SPDX-License-Identifier: GPL-2.0-only */
>>>> +#ifndef __EFI_LOADER_AUTHENTICODE_H
>>>> +#define __EFI_LOADER_AUTHENTICODE_H
>>>> +
>>>> +#include <linux/types.h>
>>>> +
>>>> +int efi_authenticode_verify(void *efi, size_t len, const char *keyring);
>>>> +
>>>> +#endif
>>>
>>>
>>> --
>>> Pengutronix e.K.                           |                             |
>>> Steuerwalder Str. 21                       | http://www.pengutronix.de/  |
>>> 31137 Hildesheim, Germany                  | Phone: +49-5121-206917-0    |
>>> Amtsgericht Hildesheim, HRA 2686           | Fax:   +49-5121-206917-5555 |
>>>
>>
> 

-- 
Pengutronix e.K.                  |                             |
Steuerwalder Str. 21              | http://www.pengutronix.de/  |
31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |



