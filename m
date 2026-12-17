Delivery-date: Thu, 17 Dec 2026 17:41:30 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeEXq-002xgX-0W
	for lore@lore.pengutronix.de;
	Thu, 17 Dec 2026 17:41:30 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 88754202965
	for <lore@pengutronix.de>; Thu, 17 Dec 2026 17:41:25 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="tx/QhtgU";
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=eU7RCsyL;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=none
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797525685; a=rsa-sha256;
	cv=pass;
	b=C9OWv444SxoW2On0UHIQmFL9PTzIsOOnF2Af/Psokz1YmAdfXz5KGJMvVh4fnKMldsJxNe
	jhUkpJd+SJHDMIOPlZwKeIgvEhD/85xFHT78LP6KaILXzJVkb/8ALphjW9sJH1iks2MR+p
	a6+tBCTxkX+Q9iMyrfeR3UhIL7+n6jTTv3w8YcA+dirMGPYPLAy3sHw8MENPFx0g6DnPwc
	DCb7lg/l/1jqM995pZNUOXb5YSKVfngoZzLPCR9CogRDow1A54r8l0oiwj4sTaQ0xZFcCt
	tMxUUhxlkXLYS3FRZYsfST1V5EHdZ9nXXnVhi1j/TWmSTCAsOgkXz8Ar9U4LHw==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="tx/QhtgU";
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=eU7RCsyL;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=none
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797525685;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=hkpGaTTygfZPIDT6LW4vSyRU7N/jcpmUb6qcWBZiHSY=;
	b=L2xEvN2/TWnbDFlq3lpiN/SulYa1AfJCVbdkXm/VGxJKB0f+FwRSvoEst9HD78YWlcI0Rg
	CrFBlTFWpW/fOJ1WzKMZRs9UNshl9k4W6ess8S/2Ca4BtUx/OyBz7Yy2E6qGZbdw3xXFw/
	r1HtnWekaXgWPAvePAyITVlSbqRCchA2F3XWM6uqeX5w2TZyB8BqinLXwyQEDb7zmjMpUL
	f0KmuybdEFSEpVMn9vHIE1arHbC38Kn5C0WUtQe3pkePjGrHu2GSsmfyfpVcCL+AvO573Q
	Loo4zaXbZrekZriV9HImsYrxEVF0tf5pEkcGnyt80PF744sL+LPMtAPwnlhLBA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hkpGaTTygfZPIDT6LW4vSyRU7N/jcpmUb6qcWBZiHSY=; b=tx/QhtgUhzex27
	zVBfsLqBezkDuirp45vwq5c8gZK0Z3Mio7a56m/MzCb/FLbBdW8ycJMFtqv/m9IZjZvQu0Hq5Tzqg
	a8+eYEdF2FcmV7Qym0kuYFfXrlS0ISbHnm+3CBtBhoRJfTVAMBIueLYJhQdt5BgbI4Tt2aOJtFU4r
	Ctx4/Q+29ABo2BdlSOurihD2f3xulX2y61OU0/ik/Ynx3OSnW3gAnecy9jmbTBQfRSc/l1OzX1Pgf
	qksIFWxXHvrxb9u9C5fAO/RnQ9C8pDQ74uyr/4A9t6koKBN5lWoHYumr7bRjtd5pLdlYScQo1JPJG
	vn1DI0xE4dFivQzQkRaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEWV-0000000HPPB-0t4X;
	Thu, 17 Dec 2026 16:40:07 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEWM-0000000HPML-2A4N
	for barebox@lists.infradead.org;
	Thu, 17 Dec 2026 16:40:00 +0000
Received: from [0.0.0.0] (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: afa@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 6697A205A7F;
	Thu, 17 Dec 2026 17:39:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797525592;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hkpGaTTygfZPIDT6LW4vSyRU7N/jcpmUb6qcWBZiHSY=;
	b=eU7RCsyL3fuT+CK4FWG3/r/S2D1za9JMYnoh+WjjamRmHabQZqbN6en4T2UUOLqB2mljWT
	JgkG4pUlcuoTwD39VWrxOdJEmF5AimewjYCw266ewvR5wiSXgbT9FpGFBI0KDwdeAR3sAI
	hVBtAnWWXtBL7I/8kSj97Xffg4xeuXp4XFxEVUYKNu0PsQYarJfDhNVOQXyGNo8k31aQUO
	rH7ePpK4YpXogMNwd8x21nBUE37Lnirws+4TgqtqjNVSD7MPI80iLCSDlWG2g471/86FJT
	FAcDST5B/SYzJjHwkleoDIkUjHHcccQzABe7h9lBSZwL/rsNQ6VzjZJJgqetBw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797525592; a=rsa-sha256;
	cv=none;
	b=TewrJJodJAAHe0MjhBtTty0X7E4IZm/KH0d338AoraTY7fxYjBQQXCY6zbjFh28V8XqizX
	BSW37cUCPF0P4SPw7t4MgskFLhTq6JHg4PpRcP5M+gNUQgb7IDP0kpmN2RZIsGqqXZA1rM
	rwvzSE+t5jqrxGvx3ZTevxTkHTn3LnPtusiX+YY5PNZfeAtA1RQIMYYKyylhbRc5B6T5Lq
	QTuuzvHdFwlVjuVwIgzJvGRaRY3FnYYQxJjlEubnTlITjBsFg6hdvPamJjcq5sCkjfnbls
	gApoupMs0KVHoWaU/frjFHchZyBrvdNbZvRy1T5VDGqB2RkywHGdeRjznPoAxg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=afa@pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797525592;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hkpGaTTygfZPIDT6LW4vSyRU7N/jcpmUb6qcWBZiHSY=;
	b=cfyj8JdXE2l82Oap+phw9aJkZ4cFh7xRwXwRVS/E5J/XT4oi7EeUZmndbG3yPAQ3N6P7n5
	kHl0qpp0uZzPvwY3i5K69LfMs2cOJXQoEOtfmotx98kL9iLW/LB/0joDnYBhd2kcYwEtbm
	nTt3OvmNCVCSpnbk7UnwuU5yYD41IPS6074zzMaiDiRUkvAlH+mxBfqJ6fmlZxaMrYEbsN
	CuW4zizEN9rkOiPA2byzC3qjWTlWp0jZHpVI3VMIk7eG6AIsiiumfGZvcqz0dhFOgQyBd1
	ih67qrbNYZdltLMnem9maSJZLcisl4YZqnujPPvsY+Agdb8G92zJJ9HH+mq/2g==
Message-ID: <466fb5c7-7f16-4f61-ac34-400a1f5cc7ae@pengutronix.de>
Date: Thu, 17 Dec 2026 17:39:51 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/9] powerpc: fix the gcc and clang builds of the powerpc
 defconfigs
To: Alexander Shiyan <eagle.alexander923@gmail.com>
Cc: barebox@lists.infradead.org
References: <20261217154145.3859463-1-eagle.alexander923@gmail.com>
 <e3df6ddd-e268-4e90-aa1d-82a3dadb0df4@pengutronix.de>
 <CAP1tNvRZ9rZGz05qFFfU+dY6dVq5f_jtgzv9F_YED3wSO=W25A@mail.gmail.com>
Content-Language: en-US, de-DE, de-BE
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
In-Reply-To: <CAP1tNvRZ9rZGz05qFFfU+dY6dVq5f_jtgzv9F_YED3wSO=W25A@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_083958_728677_8AE590D4 
X-CRM114-Status: GOOD (  19.00  )
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hello Alexander, On 12/17/26 5:32 PM, Alexander Shiyan wrote:
    >> On 12/17/26 4:41 PM, Alexander Shiyan wrote: >> I haven't looked through
    the patches yet, but I notice that you did not >> touch the Github workflows:
    C [...] 
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 SPF_HELO_PASS          SPF: HELO matches SPF record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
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
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: 88754202965
X-Spamd-Result: default: False [-64.61 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2607:7c80:54:3::133:from,2a0a:edc0:0:900:1d::77:received];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	FORGED_RECIPIENTS(0.00)[m:eagle.alexander923@gmail.com,m:barebox@lists.infradead.org,m:eaglealexander923@gmail.com,s:lore@pengutronix.de];
	RCPT_COUNT_TWO(0.00)[2];
	DMARC_NA(0.00)[pengutronix.de];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	MIME_TRACE(0.00)[0:+];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FORGED_SENDER(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	FREEMAIL_TO(0.00)[gmail.com];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	NEURAL_HAM(-0.00)[-1.000];
	MID_RHS_MATCH_FROM(0.00)[];
	FORGED_SENDER_FORWARDING(0.00)[];
	FROM_HAS_DN(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	RCVD_TLS_LAST(0.00)[];
	TAGGED_RCPT(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	FORGED_RECIPIENTS_FORWARDING(0.00)[];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: 7hbwuqxz47z997rtz837jkwae46k8ro9

Hello Alexander,

On 12/17/26 5:32 PM, Alexander Shiyan wrote:
>> On 12/17/26 4:41 PM, Alexander Shiyan wrote:
>> I haven't looked through the patches yet, but I notice that you did not
>> touch the Github workflows: Could you extend
>> .github/workflows/test-labgrid-pytest.yml with a LLVM-enabled build to
>> counteract future bitrot?
> 
> I have never used the workflows myself, so I would not know where to start
> and how they are wired. In theory I could look into it, but I would rather
> not send a CI change I cannot verify.

Open a pull request on Github against https://github.com/barebox/barebox
and it will run that workflows as well as others. There's already a
powerpc configuration in the test matrix, so you just need to add one
more, but with LLVM=1 as env var. The container already contains
LLVM/clang and sets LLVM_SUFFIX, so exporting LLVM=1 is all you need to
have it build with LLVM/clang.

>> Also, is LLVM for other architectures something you are working towards
>> or do you just have a sweet spot for PowerPC in particular?
> 
> No plan behind it, I am afraid. I am ill at the moment and decided to
> spend the time building defconfigs. Since I already use clang for my other
> projects, I started checking barebox with it too, and a group of issues
> showed up that could be closed in one go, so I sent them together. It is a
> ready series of accumulated fixes, not a statement about which
> architecture matters - there are other series waiting in the same way.

Wishing you a speedy recovery and thanks for taking on this cleanup. :)
clang/llvm support for RISC-V/ARM has been a feature that has been
requested more than once in the past.

Cheers,
Ahmad

> 
> Thanks!

-- 
Pengutronix e.K.                  |                             |
Steuerwalder Str. 21              | http://www.pengutronix.de/  |
31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |



