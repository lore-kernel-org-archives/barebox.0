Delivery-date: Wed, 16 Dec 2026 10:18:42 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xdl9m-002Vln-2R
	for lore@lore.pengutronix.de;
	Wed, 16 Dec 2026 10:18:42 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 3ABD120210F
	for <lore@pengutronix.de>; Wed, 16 Dec 2026 10:18:41 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="Np1YPHR/";
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=V2a4IbsQ;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797412721;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=d0druHokOt7WyU7IdEQX5oqAnDRzcj+//DgPcreMSCM=;
	b=BhDw9nhxqOU7YV/ShGlCG8F97YWMEknUuCcD0hH9H0hTccI3gWhQcF8EV2oT+O1/+spR/g
	0sm5A0ROm5ZQUoI9bPfbafEl+gl8FAG+PH0XdW9B56n7uBFN7GedOfTJ4IWbV4eQH5fugl
	+7nRYeVDwYrd2sHTX+XzsnaYhjIgd6zbqZ0TtUOPnKL+OyfAzj2w472JBFUO5XZ3igl9I/
	q58+lsv/LSg+RANFVaNhk5u9Xa5zqa3fxHPaDHcv8OCKzwfJEDaE/aKidMrFQd9oxA0YnH
	xafbekVsne8C8cY2aZnPBUBqKmyViSDPVq+x1bhD+3W7uIenr/RZmr/HNJCrvA==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="Np1YPHR/";
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=V2a4IbsQ;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1797412721; a=rsa-sha256;
	cv=pass;
	b=DdaNzFNfivMFvgvMPfTzEIIU9Sm9gv0xcXqGDZiHXpQx2VTkHYcpa1WUcIyMyCtKyepu1o
	Y3GnbgO8Bdg5inlFogBU/HOTlKfeRbohIgMwS3bScwwbUsJKy4bf14YnRJ5IncVjPdTm1w
	PIQVH2pkJPb5NGEa6q2yQpeUIxhbo40z6ugXn+t5wCFkH8rjw1AUD+73qmiKdIz/LashcK
	tQk+whVWtfHI94UqBET7F/UAZFEEcA8UJJZecR+hQT2FSoPchYnzMtnIc+RhgGnl5RmSBg
	zJMRf/JPSjbJn3uQy7mpwaBZmK/xijq+Git7ayzoiF2zwQU3hMttHzct3FlJlg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From
	:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=d0druHokOt7WyU7IdEQX5oqAnDRzcj+//DgPcreMSCM=; b=Np1YPHR/B2wiRa
	ns9YzoLK9ZTonXIGYREa0A14nfbl/ZteAGKvMRwIu3liZtef5ARppg8qv0wWDwJnSSrlGGm88RniM
	fAx+fQd6h9XykvOP1mbnw2NWBaiHQcfIIjid7/Cmg+Tae8EYZnPNOy6w+TguIJ6RDJgledghrUJ0D
	1/8H2OQhR7FxEcx/LpKJuZHJc/fWv/PK6kGplbb7vEYd3n/K08Of0IpSCtWwyGCZ03lKGzWpe+xFw
	X9x33qc0Gjkb64vCVCVsHCumAbCrZb+Nde/maTBkZVOYD8kL7MFXwV7M72Ppk9v2xFwXO4XTmiP42
	jFRnttRMsH5VJmso+HoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdl8i-0000000D6Wc-19ob;
	Wed, 16 Dec 2026 09:17:36 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdl8f-0000000D6U6-2zT3
	for barebox@lists.infradead.org;
	Wed, 16 Dec 2026 09:17:35 +0000
Received: from [0.0.0.0] (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: afa@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id EAA26201A7F;
	Wed, 16 Dec 2026 10:17:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797412652;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=d0druHokOt7WyU7IdEQX5oqAnDRzcj+//DgPcreMSCM=;
	b=V2a4IbsQAyKmp6dbcX2Kd1o1nhlsbo6qT6e2RfBNZWfMVwkhYaWoxjxP7Y2wSF/QtxLmO0
	sgZLgQLfexoIed488c2dOr+aHkHdcc04W5XZLSfT1sC/HpcsmwNEdOblThXAp6hnIxoVEZ
	y9wry09xHygI7FNsPS883Zx0UauQbl9i5xV9KsAXLuFxZVbFyksRki+o3eQs6U6Rd3b0md
	YRFykdiJxWmTF1zOCbWF5nZ/wDEIsHiTBBgGfAs47KhKq44uyXgRXQv/iRwJ4frNHMqFXY
	FoWwwmfQ2ode1YxlIjzFZtyiUunUUdwGlc5yxaYDUSzQRNjFVoSiMZItEbd6lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797412652;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=d0druHokOt7WyU7IdEQX5oqAnDRzcj+//DgPcreMSCM=;
	b=OP5Ywz2xLiMHDY8koZc48gHXR1s1xNulEt36jFxKjP8Oxs3EoXwu5FH99VxzoJUxZ2JwXN
	EiuNZrqKbKXhTDup/mb+DpSuNebXgwWHyaXh/spV+EKlB+l/8F3P0BZIb/dm7Z6FygFJgA
	DGuc24l0QVVv649fqU5Y66Qh8LbQ1zhhumNdh0QEhjO65iaS1//hkkh/sFsOl5oLavmOjH
	4dPjr8uEJbkDLbWN/vUjro/eK8n6GJ1/knRyYws8djb4BkVfXxh0vbO2yzn5tG+9pO3JFx
	m+u6I4P63bSX2aTc/G5aRmLzwayx8bzxb+pp459AjtTQXmkOwpTLaCZD8yR8Eg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=afa@pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797412652; a=rsa-sha256;
	cv=none;
	b=KDXqXdOc2ZJLpwGyjzpyhQz5dLS+IVR7T9xwVVntwUGGsjxEK7YIOmYlfyMfSPPMudOQ6z
	MT0wLKmXJRC3ZkS8bcJyFmst3ehjl2hCmjA3Ar/8h0mOM/9MRUWELHL0NSTymjfC8a6Lzv
	MyPKXbc4mz0Jxihtw2tNP6YSL/lSSNxq4GP/mgw9Kobpt22ct9jdJdyhu/4UOtb89ykfKu
	P4CEob/ZhNVWGsyjGaHkpN9zLGfs0WQ/Vy2lSt9UCPU9Csxa9v9Aaknb6Kketv4bXCB4t8
	wj2ejnT4q8hKhEEizVJPUnufJ7Pn+53NiKItZh6ZL0ajJnxFVg8yUj+38v/dQQ==
Message-ID: <0a4602b6-ef48-4dd4-ad49-01a33aa5a974@pengutronix.de>
Date: Wed, 16 Dec 2026 10:17:31 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/4] tee: optee: add the missing SPDX identifiers
To: Alexander Shiyan <eagle.alexander923@gmail.com>,
 barebox@lists.infradead.org
References: <20261216091318.3844392-1-eagle.alexander923@gmail.com>
 <20261216091318.3844392-5-eagle.alexander923@gmail.com>
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
Content-Language: en-US, de-DE, de-BE
In-Reply-To: <20261216091318.3844392-5-eagle.alexander923@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_011733_905882_02ED11D9 
X-CRM114-Status: GOOD (  18.28  )
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  On 12/16/26 10:13 AM, Alexander Shiyan wrote: > drivers/tee/optee/avb.c
    and include/tee/avb.h were added without a > license tag, unlike the other
    files of the same series. The code is > derived from [...] 
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 URIBL_BLOCKED          ADMINISTRATOR NOTICE: The query to URIBL was blocked.
                             See
                             http://wiki.apache.org/spamassassin/DnsBlocklists#dnsbl-block
                              for more information.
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
X-Rspamd-Queue-Id: 3ABD120210F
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
	FREEMAIL_TO(0.00)[gmail.com,lists.infradead.org];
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
X-Stat-Signature: qqtp539phw1oiztayhsmqjk5w3djtxaa



On 12/16/26 10:13 AM, Alexander Shiyan wrote:
> drivers/tee/optee/avb.c and include/tee/avb.h were added without a
> license tag, unlike the other files of the same series. The code is
> derived from common/avb_verify.c in U-Boot, which is GPL-2.0+, but this
> driver is GPL-2.0-only like the rest of the RPMB/AVB work.
> 
> Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>

Reviewed-by: Ahmad Fatoum <a.fatoum@pengutronix.de>

We still got quite a bit of files that lack this, so thanks for fixing some!

Cheers,
Ahmad

> ---
>  drivers/tee/optee/avb.c | 1 +
>  include/tee/avb.h       | 2 ++
>  2 files changed, 3 insertions(+)
> 
> diff --git a/drivers/tee/optee/avb.c b/drivers/tee/optee/avb.c
> index 0adbee6258..3eedefba0d 100644
> --- a/drivers/tee/optee/avb.c
> +++ b/drivers/tee/optee/avb.c
> @@ -1,3 +1,4 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>  #include <linux/types.h>
>  #include <tee/avb.h>
>  #include <linux/tee_drv.h>
> diff --git a/include/tee/avb.h b/include/tee/avb.h
> index 3873b5c59b..583efb328c 100644
> --- a/include/tee/avb.h
> +++ b/include/tee/avb.h
> @@ -1,3 +1,5 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +
>  #ifndef TEE_AVB_H
>  #define TEE_AVB_H
>  

-- 
Pengutronix e.K.                  |                             |
Steuerwalder Str. 21              | http://www.pengutronix.de/  |
31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |



