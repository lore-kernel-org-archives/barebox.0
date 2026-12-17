Delivery-date: Thu, 17 Dec 2026 18:48:32 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeFah-002yfB-3A
	for lore@lore.pengutronix.de;
	Thu, 17 Dec 2026 18:48:32 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 36B882001FC
	for <lore@pengutronix.de>; Thu, 17 Dec 2026 18:48:31 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=xJCp4V+M;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=c5NlwxIE;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797529711; a=rsa-sha256;
	cv=pass;
	b=Sslk2WiGdlygxo6nOcR8/5bbFNmPnHlM/OQRWdIDHI6+LGlV4ZkRuMTYXv1AjY2K9oUfvF
	Yzop8TeafHOqOYB3g8M43oRU5v2XsBeU6ZU01Qwmim3f+h2RKANk2h2M5RzSpLFSu+8KMu
	Zb9LAMiJCIz3FdvjgUrC8cn3IurxGFT1RMiTiradErVsk8qJ8RxtdT6G4Ucz4lZFY+xbPh
	inCHZMeyexFmXpp2kQjU5nGEHSffrYU4QjGbmSqHRW0ZFIEeaRndAhqIgZC0mOm+C5g2TU
	Y3VRCc314rfYM+3cHD2lLhJz7SyWhM3svyCu9Q1VzD/iV+lE4LRaJPfV0pCkWw==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=xJCp4V+M;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=c5NlwxIE;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797529711;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=Xqxhq/sjChT/s+n9vJsdEN8YPdkIrJjJ42a2LQ0YC0w=;
	b=LTcJDdwYRiyawLZcQsCCes7XqJ6O0TG5YRJOD4izJUe8X2Zmw5UDvZh9hYNbSI4Ea4JlZv
	CFuGwLAsbAU/a77aTIhPPsO9+rap2ssUs8yMlUmyTbe6M6a8PPaOHtfN7ns1bCbWUy4urn
	zwvxDwPFKMpUg2YSNi/7kPshT3JhrWsB5vsIeM3PYp0zLjg2EAth62VQa8n698Lc5eYgt8
	OgU/CJouhaSg1gIcarVGAw+jfHLWedMU2dVWm9fZrzPSpfcN1OoiDn9dx6JsKEN84ztoBm
	9VpWtLHLL5gas0JHiQhq0rnzzOUnuuVn6F7awXVr4nFhOuBMOndJRtt8MJRzbQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Xqxhq/sjChT/s+n9vJsdEN8YPdkIrJjJ42a2LQ0YC0w=; b=xJCp4V+MMvUdpX
	b4gh31uCeBMVZre8SEyVIosjRx9dQ75k+mocP1BDNmfIQpjTqWQiXLOrzW1YZDJFEk9EMrEGEWzHg
	JD6k3JK/G6lXCxVcUU1EznQv8hZMWAWnmADplkqac+JLVB3wVT4IcXA6DzOSTT7KNHUc0iT+9xMAo
	KDaWmRK9bGWvcQQHdY3hz/4Ji2pa51iBmViNKudWjHxvEN0mNWDUVdbArDxcACrF6edoHuZ2/K8Y+
	KrXJTjy31SOqO4qaPR9Jhsn537R+1xbeX6c1SYSTeWrV5i/PaJFuwnBLZuc4CjeUwEkhJ9qmtqGx/
	VZyLRieScBeGhTEGZRbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeF1s-0000000HW81-2nRO;
	Thu, 17 Dec 2026 17:12:32 +0000
Received: from mail-dl1-x1234.google.com ([2607:f8b0:4864:20::1234])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeF1p-0000000HW6t-1FGm
	for barebox@lists.infradead.org;
	Thu, 17 Dec 2026 17:12:31 +0000
Received: by mail-dl1-x1234.google.com with SMTP id a92af1059eb24-1b7839816d1so1342952c88.1
        for <barebox@lists.infradead.org>; Thu, 17 Dec 2026 09:12:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797527548; cv=none;
        d=google.com; s=arc-20260327;
        b=AL68XOUs7+W5GliSP6cNgyTDFmlcFhVzImaebYCfz4WxNY0XWWNaszIQuukPl3tr/X
         OwmZbeay8jcaWWga287IFbCivfBjbMavaNuhIM/PktNpL/IXW0w4FqmG2K0Nj9rsornk
         CW5kIhuKrde+hfl42DVjJ5J6AB5Ktw3etotPXie5rS9Qbw8/9fjZyOKIeJWjokXQG6Ym
         EXew0aOODYb0ub7HTMbR0vU+s8F38RIF09JeirjtVIvZea0ntLlUnYMx6oZJ3Mq82DhL
         gHuA9FAGIxxY0e8WgG4MkPeOkCFmrqr3E6S2TgnVseArBHsOA9BMLPJYsqDEvi4QNZaH
         TwMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Xqxhq/sjChT/s+n9vJsdEN8YPdkIrJjJ42a2LQ0YC0w=;
        fh=7Yiba8wXx+vLUz4ud+g5VaEZLPel68E1Fvl1EGss/6I=;
        b=cIs2kXxqp6J9JwnhAb4uqYPILc05blskNNOsboTo7DwnuShx3doBKNI5F8RIgrGD/b
         MpSwR5mb+vPYDAqzaDkRiBCg4bbfrUt+VzjZJasKNPQN07sdIRYzxC0e40E2He4aQ/G3
         dH7+iMqL+vpH2i7nWKABMWqoJ1X2fd/7pfhsFP5i0wok0dc1Nsev1MNHkVCZL7EjOxyL
         mt+5fcXo+y5sUUClqlKtNrddGg5/YSdmes+Unt5jROCfBGVPpHWJOyCF5YU/J8efG6Cw
         Dsi+EegElWQDgrtA/JRs/yX2rLzjR38fRszQgGX4TEls5pfXKQHckYr2lFqIq+Xkwu+d
         ZaCw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527548; x=1798132348; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Xqxhq/sjChT/s+n9vJsdEN8YPdkIrJjJ42a2LQ0YC0w=;
        b=c5NlwxIEUNaEqnNwuDZ4NsHiuDCFuacM66eqKwAp8+S64iidEy/Z2uEpHP1AfoZ47Y
         IaCtvEYpB1RXawImTIf9S3rTBmbUJLaBSgu24VA2kCq2MXqU8CDHPaWtA4Zq3SouosiS
         RITyB/y6yZauQlJplWZhRByRI/zd+kyrZFSkdUMgnd5KB8uItVeS9ro7/HHI2KRwe8Wn
         z8ebGHf4qtmM6jUgUIR9362aVli7zhcOcgYUMVzlnYIAG+rBJymJEdRA5FxaYv3tGadY
         dlJvXWTvLKXIrG/9xfZiHlgNSI6U2JMf1r1aJ7r7ReUl48bV2CnDx7CyMRe1jcsno51A
         MYyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527548; x=1798132348;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xqxhq/sjChT/s+n9vJsdEN8YPdkIrJjJ42a2LQ0YC0w=;
        b=btcqFLPTfuJQJrBlSI2wo2gqg+2jVh4t7efVSYNVp39acvC9l91OfYoxWl9NPIBffK
         tqZeALsWfZZHs7KsFTbv9oWLCC5Hg7EsvPIXJfEKu5bMHR1N1XXwKnyfjniJfCk1FXI6
         Ov3Z8bghQuFuUCiptJ3d1VSIInqL+Dzv3XwXJprP+ld8jcGVqOKMNGP3RGQZX27b9Ml6
         /Jyw0DopimgP+APoZp5UdoBEoF8RP0oNQQMPS+cDmQgh/uvvRohCsQ2fqu1JF1n7yF5L
         NYzzwCBwBK9hxMZNDMOLQnlBiCJ7hdiYQbEtZ8GvoO+11OyVH47Em+SFRcblwU4oBs9k
         D8qQ==
X-Gm-Message-State: AB4q+uG+12U9CbcaXhI+CZqDABVOhrLAa6QuW6+qXnZB+Qhk+9xU/mj+
	AKGv8Bt0xv6qEdBV5zuF/xjAZByuIZncMT+aOy1bW+S0kdwSCnto/u4SRIP4MXl1qfk/44EoTh8
	TnE32UU99h30cziTiEITD9yCXqdVCrEIFibEn9m9zvw==
X-Gm-Gg: AZFdTZem809IWiWnBBsua3QhK7v+A4wHQmGMTyorbbAQj49eI3mTi53w+D8xMMvER+M
	weqvcoP6/t4fPPFsTizi6j/23uxRLxxKdb6yeEYofSCJ6JBrhnJ1FahAxMrWCj6yyvEORqpqX7N
	oZ3ulG7TAiq0DMU8X0Z+IjP87NAVsrj9x9rWOs4YC44dHKCmIm3mEGVkjbfrzhGU1hnjH7vvb/6
	4JagyZZH8azvYbgY9VTlMlczin3sfoD2TBO33gnjmw7WuGcZ+Q8qRoQ3j7mILDOO3WVTYW4C7Il
	oOKmWT5tKOqB0jpJBPsadKjUR7oxuqb6FUSslEASU6jlpn6LpjmkbwVK6X3lpdfZoiMP1YEEssW
	t0m8sMUDZ34BjJYF8zQSmDkHornn+UNYbQ2fVbgFjanYJiiXmOy2aBz7Jvq7OLILQ8Lq2Z9gLX9
	GR9m9q9Mps2LJg/E2Uf7K8o2KnkcPGWhWHEjg83SM=
X-Received: by 2002:a05:7023:e55:20b0:1b6:18db:1664 with SMTP id
 a92af1059eb24-1bc0c4e65b3mr2126529c88.27.1797527547881; Thu, 17 Dec 2026
 09:12:27 -0800 (PST)
MIME-Version: 1.0
References: <20261217154145.3859463-1-eagle.alexander923@gmail.com>
 <e3df6ddd-e268-4e90-aa1d-82a3dadb0df4@pengutronix.de> <CAP1tNvRZ9rZGz05qFFfU+dY6dVq5f_jtgzv9F_YED3wSO=W25A@mail.gmail.com>
 <466fb5c7-7f16-4f61-ac34-400a1f5cc7ae@pengutronix.de>
In-Reply-To: <466fb5c7-7f16-4f61-ac34-400a1f5cc7ae@pengutronix.de>
From: Alexander Shiyan <eagle.alexander923@gmail.com>
Date: Thu, 17 Dec 2026 20:12:15 +0300
X-Gm-Features: Aa3M54qtCoRw3c7vWRLUkNNBPmp4xdjAMuu6J37f4x055QwEstPiRHZuwZKXJcQ
Message-ID: <CAP1tNvSNdt=aBsT9+DgwwLR0pQxYSP+nJK8aL4h5qmhL3tViYw@mail.gmail.com>
Subject: Re: [PATCH 0/9] powerpc: fix the gcc and clang builds of the powerpc defconfigs
To: Ahmad Fatoum <a.fatoum@pengutronix.de>
Cc: barebox@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_091229_337267_364DA508 
X-CRM114-Status: GOOD (  26.02  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Thanks, will try it. чт, 17 дек. 2026 г. в 19:39, Ahmad
    Fatoum : > > Hello Alexander, > > On 12/17/26 5:32 PM, Alexander Shiyan wrote:
    > >> On 12/17/26 4:41 PM, Alexander Shiyan wrote: > >> I haven't looked throug
    [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2607:f8b0:4864:20:0:0:0:1234 listed in]
                             [list.dnswl.org]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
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
X-Rspamd-Queue-Id: 36B882001FC
X-Spamd-Result: default: False [-12.91 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[google.com:s=arc-20260327:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	R_SPF_ALLOW(-0.20)[+mx:c];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	MAILLIST(-0.20)[mailman];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	MIME_TRACE(0.00)[0:+];
	RCVD_IN_DNSWL_NONE(0.00)[2607:f8b0:4864:20::1234:received];
	FORGED_SENDER(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	TO_DN_SOME(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	RCVD_COUNT_THREE(0.00)[3];
	FORGED_SENDER_MAILLIST(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FORGED_SENDER_FORWARDING(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	MID_RHS_MATCH_FROMTLD(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	MISSING_XM_UA(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim]
X-Rspamd-Action: no action
X-Stat-Signature: dc1kauocrouyjj78de5rzfyogdwzaswi

Thanks, will try it.

=D1=87=D1=82, 17 =D0=B4=D0=B5=D0=BA. 2026=E2=80=AF=D0=B3. =D0=B2 19:39, Ahm=
ad Fatoum <a.fatoum@pengutronix.de>:
>
> Hello Alexander,
>
> On 12/17/26 5:32 PM, Alexander Shiyan wrote:
> >> On 12/17/26 4:41 PM, Alexander Shiyan wrote:
> >> I haven't looked through the patches yet, but I notice that you did no=
t
> >> touch the Github workflows: Could you extend
> >> .github/workflows/test-labgrid-pytest.yml with a LLVM-enabled build to
> >> counteract future bitrot?
> >
> > I have never used the workflows myself, so I would not know where to st=
art
> > and how they are wired. In theory I could look into it, but I would rat=
her
> > not send a CI change I cannot verify.
>
> Open a pull request on Github against https://github.com/barebox/barebox
> and it will run that workflows as well as others. There's already a
> powerpc configuration in the test matrix, so you just need to add one
> more, but with LLVM=3D1 as env var. The container already contains
> LLVM/clang and sets LLVM_SUFFIX, so exporting LLVM=3D1 is all you need to
> have it build with LLVM/clang.
>
> >> Also, is LLVM for other architectures something you are working toward=
s
> >> or do you just have a sweet spot for PowerPC in particular?
> >
> > No plan behind it, I am afraid. I am ill at the moment and decided to
> > spend the time building defconfigs. Since I already use clang for my ot=
her
> > projects, I started checking barebox with it too, and a group of issues
> > showed up that could be closed in one go, so I sent them together. It i=
s a
> > ready series of accumulated fixes, not a statement about which
> > architecture matters - there are other series waiting in the same way.
>
> Wishing you a speedy recovery and thanks for taking on this cleanup. :)
> clang/llvm support for RISC-V/ARM has been a feature that has been
> requested more than once in the past.
>
> Cheers,
> Ahmad
>
> >
> > Thanks!
>
> --
> Pengutronix e.K.                  |                             |
> Steuerwalder Str. 21              | http://www.pengutronix.de/  |
> 31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
> Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |
>


