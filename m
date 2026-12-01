Delivery-date: Tue, 01 Dec 2026 11:17:54 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xYKvq-005BN3-2p
	for lore@lore.pengutronix.de;
	Tue, 01 Dec 2026 11:17:54 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 326DA201911
	for <lore@pengutronix.de>; Tue, 01 Dec 2026 11:17:54 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=gdZlHmeS;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b="gk5+oe7/";
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1")
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796120274;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=sTbFnHRINn2oYLf8PBYKfNc2uO1RprfglzoXWeF4saA=;
	b=CKMgwl5qLqzGhQMFai1GEfm0GUioH+f/dCPvFusWsXM1gGDM5ruqgKV1TeBNMa5gIIsOQh
	NChDQIzJL+cA0g6lb0fFECvBy8IIFBiyg7W7/h6NoSFJHc4N7Cze71h7Hk/p9UVEy8aNZ5
	8zxiRlRHgSWjLvU6BRutIPlgK57C+rT1bvOEXFP9YmI7ApDFXsgHmL/JOH18h9k+0qaQeS
	r3wZOq3sZNIqkrn/Pc70TJQxff3PFEce8JEqp19uv6JmINP+pZSl+BCsV/ZXWZg27hrvED
	UVNQpbbPPuUHsDLusADumRYO3GTgS/un2VYHlGwVZDBqvWz/rHMJB4e2ym7gig==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=gdZlHmeS;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b="gk5+oe7/";
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1")
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796120274; a=rsa-sha256;
	cv=pass;
	b=BlJk+tfrm/v8uB9rr0CVQxoxdwCDdhG79PC2gQo6l/wAi9Nl5DBYOlwSRUR4q+6BxMs56U
	WYsx/j/b0vvqx3+SVW7l9PI3OcYuFLtVV0bY6c4+x6TNF8O7/1tjUqVij5HhOm/XHk9vJB
	P8oUioaRw7hxOeGFoJew4OMWbYp3mtOjqQPIcwJRd2xVxkJyTASpTfWlG4Qi+9kPqvueBO
	VAowId8fT9P5CHM16Tbpeab3GmTgwbvaz9tbR6Rd4vnhK7DBlOvtgB5hyJhPP9t10W9ie+
	RsqG2hPbAirh28NOt8DLCYVN5jfdA6Z5ZK8bbDM4FFTYl36icUSLGHYdkFtvUg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From
	:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sTbFnHRINn2oYLf8PBYKfNc2uO1RprfglzoXWeF4saA=; b=gdZlHmeS6hgxNA
	JPiPep/1qny76Sv6EK/VEBJ8w7X1M4sD6bW3MAfv+Vjjk8H9FH0h5KptTw+o7ayr2yolggatEDA9W
	CgesY/tdRo6jLtuKSGT7wu6SpHxG6fSa5bn65Dw3Z5quKnko6K6F/wD47IJ5o9pcBS3cs4mU4NoT1
	5m66HN2wNr+bwB9TS8rZpblDsiGZj+RTLqwo92okrlRwoFTnix7Hv1Co+GcHmvB96oZnyfhp/rIm3
	0osoWfC47QEETqvXX95OK2a1vzocZHZpztOURdHnXhpNzsZo/BxOadk7V+4v3D3E42MEYfoUZ+Smi
	wRM2N+Whew+Q/BACC1aQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKLx-00000007Eij-0OYU;
	Tue, 01 Dec 2026 09:40:49 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKLr-00000007Ehd-14Zg
	for barebox@lists.infradead.org;
	Tue, 01 Dec 2026 09:40:48 +0000
Received: from [0.0.0.0] (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: afa@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 364E7201A9C;
	Tue, 01 Dec 2026 10:40:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796118041;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sTbFnHRINn2oYLf8PBYKfNc2uO1RprfglzoXWeF4saA=;
	b=gk5+oe7/kZLC+O8JHlxu0dsqrn/WQyXTIJc0tuERp+kelkoNGEriTyRrijF9IF37whTxd0
	tmmGS7zmpe8ZoefTZoHnLGQpYDlDMfYGo2//HBTFPrdAoCqnjeBKJR6l7vFQD+XbTJ8z48
	V0S66xOmT4Go0gHB7Sdjf6bJcC734Bkj8jQpt8XlNGuzA877vfZc0OnjmRJ3j9pLjW1Kd2
	ZiWjEuhhbiBVUB+kzMDSrfzAgwu204M9rk3h372uc2GjqliRoBx+AVXKQsNqaPnmt1ezsH
	r9trWG4+N54RGgB2k2143TZoj2ZlYtZXODChnJMM4bEbtK+wsiL/YYCoMVYaww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796118041;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sTbFnHRINn2oYLf8PBYKfNc2uO1RprfglzoXWeF4saA=;
	b=LkNXyQUbXeA/0g02tNDLR6ykvS44XpFndIXgAdJJfxWRXtcGljuW1MQ7y+9WVjO+8Jn9EE
	1cFmc7jD7PjIHcnfsag0GlQPIgn9FZ3uZGncmwSkTUseNGgH3Bqv719ucO4qy4FLStukMl
	3z0140BIdES5eicrh4/Y6Ajz3hyTtqAVUlEYm8hJzinrb2PQr/01Tmdf3XQpjGWvcXlhUF
	440c1O1RvBX1PSzZfl+Qc3MH7zLzDRH9WnCTKAzbNGcPDawvGh/QLCTclt0777f6MM/Gho
	W2nhOUbtvRwy5GOXzl7A4vJfAKCpJmzCFyStAb5+853lIrk7pDTBd/PLxbjzQw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=afa@pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796118041; a=rsa-sha256;
	cv=none;
	b=c6ePjythLgt+M9Die0qpKgx7Aiu04iWALCD2v2TgS5OPNKkIc8DrKzsTiS6jjW8uF4GyfX
	aasILaeWFChOd7YF1jlRzq+xsIrHf2zOE9YW9F5m7zqtgMZNvARR+LLMqnicb5K7Pckacb
	SCOv3TDMB8v5YPGTQwxKPj+6/t7P9PN6t2xIp54/7T7MZAFGz/6mzEUtftnlAon4JAjIm4
	OPt7WP0Cpuym66XjhYOwLGpuP0pPqbfzdP8fGz8zghhwvP021BxBGlZYY1DcTEPVzN9XAj
	JNN4TlNfLGf9AmsSpSIYeWhhkzaXy12IrjFxBwJuA6VsFxIb4TWV3B/o56WVZQ==
Message-ID: <e8718670-1b80-43f4-b44d-a037a42bc3a9@pengutronix.de>
Date: Tue, 1 Dec 2026 10:40:40 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/5] ddr: imx9: allow DDR PHY training errors to propagate
To: Freimut Diener <f.diener@pengutronix.de>,
 Sascha Hauer <s.hauer@pengutronix.de>,
 "open list:BAREBOX" <barebox@lists.infradead.org>,
 Andrei Lalaev <andrey.lalaev@gmail.com>
References: <20261127-imx93-frdm-2cs-ddr-v1-0-64f5a99b3e4b@pengutronix.de>
 <20261127-imx93-frdm-2cs-ddr-v1-4-64f5a99b3e4b@pengutronix.de>
Content-Language: en-US, de-DE, de-BE
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
In-Reply-To: <20261127-imx93-frdm-2cs-ddr-v1-4-64f5a99b3e4b@pengutronix.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_014043_629722_66D8477B 
X-CRM114-Status: GOOD (  23.02  )
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hi, On 11/27/26 10:42 AM, Freimut Diener wrote: > The i.MX93
    FRDM needs to try alternative DDR timings when PHY training > fails. The
   shared training code currently hangs on failure, preventing > the erro [...]
    
 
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
                             [URI: barebox.org]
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
X-Stat-Signature: 8qox9d4zoj1z9ohb1i7nrs4p1ehckqa1
X-Spamd-Result: default: False [-60.61 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	BAYES_HAM(-3.00)[100.00%];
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
	DMARC_NA(0.00)[pengutronix.de];
	RCVD_COUNT_THREE(0.00)[3];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FORGED_SENDER(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	FREEMAIL_TO(0.00)[pengutronix.de,lists.infradead.org,gmail.com];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_THREE(0.00)[4];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FORGED_SENDER_FORWARDING(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	FROM_NEQ_ENVFROM(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	TO_DN_ALL(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	TAGGED_RCPT(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[185.203.200.13:received];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: 326DA201911

Hi,

On 11/27/26 10:42 AM, Freimut Diener wrote:
> The i.MX93 FRDM needs to try alternative DDR timings when PHY training
> fails. The shared training code currently hangs on failure, preventing
> the error from propagating to the caller.
> 
> Allow the i.MX9 DDR controller to return -EINVAL on training failure
> while preserving the existing i.MX8M behavior.
> 
> Keep imx93_ddr_init() fatal on training failure, as existing callers
> ignore its return value. This allows a subsequent patch to implement
> DDR timing selection using the lower-level initialization function.

Andrei (Cc'd) had the same need for an i.MX8MP[1], so if you ask me, we
should just go ahead and return the error code unconditionally.

Boards that depended on a hang will now hang in a less reliable manner,
but I don't mind. Not sure if anyone does?

[1]:
https://lore.barebox.org/barebox/489b74af-bb47-4c1c-a969-094b9ff3e9ba@gmail.com/

Cheers,
Ahmad

> 
> Signed-off-by: Freimut Diener <f.diener@pengutronix.de>
> ---
>  drivers/ddr/imx/ddrphy_utils.c  | 2 ++
>  drivers/ddr/imx/imx9_ddr_init.c | 1 +
>  include/soc/imx/ddr.h           | 1 +
>  include/soc/imx9/ddr.h          | 6 +++++-
>  4 files changed, 9 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/ddr/imx/ddrphy_utils.c b/drivers/ddr/imx/ddrphy_utils.c
> index fa88ab83a5..4f07dbb50c 100644
> --- a/drivers/ddr/imx/ddrphy_utils.c
> +++ b/drivers/ddr/imx/ddrphy_utils.c
> @@ -93,6 +93,8 @@ int wait_ddrphy_training_complete(struct dram_controller *dram)
>  		case PMC_TRAIN_SUCCESS:
>  			return 0;
>  		case PMC_TRAIN_FAIL:
> +			if (dram->return_training_error)
> +				return -EINVAL;
>  			hang();
>  		}
>  	}
> diff --git a/drivers/ddr/imx/imx9_ddr_init.c b/drivers/ddr/imx/imx9_ddr_init.c
> index 086827d9b3..9163b289ce 100644
> --- a/drivers/ddr/imx/imx9_ddr_init.c
> +++ b/drivers/ddr/imx/imx9_ddr_init.c
> @@ -619,6 +619,7 @@ struct dram_controller imx9_dram_controller = {
>  	.phy_remap = ddrphy_addr_remap,
>  	.get_trained_CDD = get_trained_CDD,
>  	.set_dfi_clk = ddrphy_init_set_dfi_clk,
> +	.return_training_error = true,
>  };
>  
>  int imx9_ddr_init(struct dram_timing_info *dram_timing, enum dram_type dram_type)
> diff --git a/include/soc/imx/ddr.h b/include/soc/imx/ddr.h
> index 4039b8d6e6..cc91e0ed32 100644
> --- a/include/soc/imx/ddr.h
> +++ b/include/soc/imx/ddr.h
> @@ -113,6 +113,7 @@ struct dram_controller {
>  	void (*get_trained_CDD)(struct dram_controller *dram, u32 fsp);
>  	void (*set_dfi_clk)(struct dram_controller *dram, unsigned int drate_mhz);
>  	bool imx8m_ddr_old_spreadsheet;
> +	bool return_training_error;
>  };
>  
>  void ddr_get_firmware_lpddr4(void);
> diff --git a/include/soc/imx9/ddr.h b/include/soc/imx9/ddr.h
> index 6435ce9d6d..bb3864f8c6 100644
> --- a/include/soc/imx9/ddr.h
> +++ b/include/soc/imx9/ddr.h
> @@ -1,6 +1,7 @@
>  #ifndef __SOC_IMX9_DDR_H
>  #define __SOC_IMX9_DDR_H
>  
> +#include <barebox.h>
>  #include <io.h>
>  #include <asm/types.h>
>  #include <soc/imx/ddr.h>
> @@ -12,7 +13,10 @@ static inline int imx93_ddr_init(struct dram_timing_info *dram_timing,
>  {
>  	ddr_get_firmware(dram_type);
>  
> -	return imx9_ddr_init(dram_timing, dram_type);
> +	if (imx9_ddr_init(dram_timing, dram_type))
> +		hang();
> +
> +	return 0;
>  }
>  
>  #endif /* __SOC_IMX9_DDR_H */
> 

-- 
Pengutronix e.K.                  |                             |
Steuerwalder Str. 21              | http://www.pengutronix.de/  |
31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |



