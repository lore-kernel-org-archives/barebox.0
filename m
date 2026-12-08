Delivery-date: Tue, 08 Dec 2026 21:53:27 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xb2Bj-007n6X-0i
	for lore@lore.pengutronix.de;
	Tue, 08 Dec 2026 21:53:27 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id A3F5820062C
	for <lore@pengutronix.de>; Tue, 08 Dec 2026 21:53:22 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=QO59a191;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=fQ+N5fix;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796763203;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=RcUAYcNTpMgeAfHZHWLCjrRP1CXFnLA7CpH1ULGWm7w=;
	b=Zpo7un6Sdqhhk7+9owKm9cHrKxmUIS6qQ7Gv0G5tdmyf3MW02emTS5/x/Yu9IIBs5VL0td
	MOOuBMPMqj/IBVKrCDBTUBPyGNDgL1VcZOndidAzdAz5is9nUlrjKr5F+kX93nnpgmgPIE
	TN/f57V5Geh2yFSl2SnDVtHe6It3YjiGd7MWr71iywbLvu8lpAS8eRgGy/K0DBWtXpi80M
	xwwiJhYOu+dHa1uE/x1f5qckMJKMpQvvESGIadcEwhbthmvdJ56S4AAEFgip9Fdxzn5tD2
	Q+UjW4NhAx4gmEHkxwJQppJcK0R+dexFs34MkI2CFIdTC9aDVy0VJCBWuQemhg==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=QO59a191;
	dkim=pass header.d=pengutronix.de header.s=20260414 header.b=fQ+N5fix;
	dmarc=none;
	arc=pass ("pengutronix.de:s=20260414:i=1");
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796763203; a=rsa-sha256;
	cv=pass;
	b=ZWYw7mlyxT901Yq5VMUhAFN5ageQNc7aTNbCr4FHbJYqHatJFmqb6J4R+wfLU3tCh8klsF
	aXB/E9rtxIsZllhNEeP2hnnxh/jvrXhHY8YoWPjiTwyf4gWctiXIqgbhEGYQuG2wl+2ssc
	1KWsqHbWfz7WRTaCqAPblqGGCJj5wFAe/X6LRCg+58CP8Mdd4/cxp25+K0yWa9ysiEI7x0
	hf54TOLJ90tFEkyE3Q/YqjBAyC3XbOvjztR9FXwwyVZs27Bz+HiZUzQT/c/yVav7Ykseij
	22seuwwuy5SjTRjG9Gqr6rWQXBBclEn8U//pMC+PFRgoiJPFJk/FAsCU7c3u/w==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:Cc:From:References:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RcUAYcNTpMgeAfHZHWLCjrRP1CXFnLA7CpH1ULGWm7w=; b=QO59a191uitCp8
	VEP9HgZYeCBhgVb5g96x0sleqnhZDvwL6gtRFjWuvwknBFu8y3eIZZTtf61iXrAiXWvL6ueQIu7DL
	7ll3XVsMLRXGfJsGl0NWugpb9MM/HPcPudgy6rbHUs4Ke91xjaT17wj4iIwX4hNxwbfEGTekbUZIe
	z8NsPlnmEIMvd4UKtdpJm2fTnLiRim20eylMFfU2SGdLQhi93kCgsA1ENBNHs7ZFmYguBqQd3qJUC
	0lrOvvGGscBiOE13QMrcrIHWFZzSm3G/uEZA1hItpJPURB/Xf8MXDRqhPtfMGiGN1fznoM6MOaomQ
	R57S8AkcRLtRA5c3J+XQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2A7-0000000AJZ0-40Nw;
	Tue, 08 Dec 2026 20:51:47 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb29x-0000000AJY5-1yoO
	for barebox@lists.infradead.org;
	Tue, 08 Dec 2026 20:51:39 +0000
Received: from [0.0.0.0] (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: afa@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 243B2201B5A;
	Tue, 08 Dec 2026 21:51:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796763091;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RcUAYcNTpMgeAfHZHWLCjrRP1CXFnLA7CpH1ULGWm7w=;
	b=fQ+N5fixnQ5YHiKHMFUKPT9FbrYvcr6rsN2DecqskRVPm9FycQEpEyQ1ld3LIsrfkjjn9y
	GNIGTQHDGLxFqfjzrpxP8PqugM61pW6cgDz2I/jY3KC7Qf9rhd6CZpXU9yzlADp47/GoTu
	83sBY8NmwaTOQipQaENgLsJpkYKlL/7tBO1F2+rMrbdj1HjLxrpNksBphGRLZYiTcONtpf
	pHk4Z+XdWIqPyRfWFfjaM0Hy69gY63IaYy4/OzpefXnZPy3eIEGeQNxU/ANzT9vhe5zJDo
	v9MYaGysZdQ+gf9oZYWJ57CAUsKv65vO7UPlxNu22Jm5SIFrNFT9NFsx5Md5fA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796763091;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RcUAYcNTpMgeAfHZHWLCjrRP1CXFnLA7CpH1ULGWm7w=;
	b=H75lhnmMZIZyWj0n+DvpKT2kGtZND9c1dKsy7YMJbwcFsCexK0dAWOAkI68SIJ3JVWjyPo
	dYa85+GSAkYqjiv5sdd+zoxs7EPdcFLM9OycqjuTMJ2t5YMXH7PaqyeKWfn2xw13FJRpyF
	vBUnR70G44bZjiu3Ymm09hHCjXgHBFN71x5dosL5GvVW2HFjat3aa0vvUyClmmBuTj+LYf
	aSeN8UOdpdMZoKH20rBTug6yFYbz79V6KfRTasScx5mClGcf2AzTf9shEc5MVjWzWIhUZn
	qyaQOqLpVhJn7NbhtVoIOArFpZcMicwig0pJ7OG4915eNTVISNd/G3ffvs+kWg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=afa@pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796763091; a=rsa-sha256;
	cv=none;
	b=es+pVXGZujkoCo7o6hXCo0LSnUa6ytiA66GgibLxsXcIVFO7GuhFHgFbX3Ft7FfgynOICZ
	Ok9/kGf61J/75Zk3VyGdf1DRjjwTKzQU2FfaTQSftlUqay1rEmqlwGKMnTGJx5Xvsb/j9G
	3UjNjFs+I6yjQkiBRpQ0sOb7WqaGbicCjZA19u1R85D9VWPRkoCsrgXfeXJthYY+y1r0QU
	frldYjs8t+PgVYfS3xZVeOOOqkS1NHEhspvBSJy1P/dQ+trhsoHSZVHXW93AR9J6kf/UTa
	o77/IN9gmIKujGYsUZ5kD1vCx8618BPyFEIrEjn0QTJ8LlnDzCL7OpNG4n4bjw==
Message-ID: <0c81c4d6-f956-4f58-aeb7-38d7c3c51c7b@pengutronix.de>
Date: Tue, 8 Dec 2026 21:51:30 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] ARM: mmu: don't wrap around in
 flush_cacheable_pages()
To: Steffen Trumtrar <s.trumtrar@pengutronix.de>, barebox@lists.infradead.org
References: <20261208-v2026-11-0-topic-pbl-mmu-end-of-memory-v1-0-8fbc2d1ccdac@pengutronix.de>
 <20261208-v2026-11-0-topic-pbl-mmu-end-of-memory-v1-3-8fbc2d1ccdac@pengutronix.de>
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
Content-Language: en-US, de-DE, de-BE
Cc: Stephano Cetola <stephano@cetola.net>
In-Reply-To: <20261208-v2026-11-0-topic-pbl-mmu-end-of-memory-v1-3-8fbc2d1ccdac@pengutronix.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_125137_939106_0E578327 
X-CRM114-Status: GOOD (  32.34  )
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Hi, Cc += Stephano, which had a patch for this[1], where I
    promised to look into it, but didn't :( [1]: https://lore.kernel.org/barebox/66e33b76-4121-4c1c-8a2d-8b6d74e3d3d4@pengutronix.de/
    
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 URIBL_BLOCKED          ADMINISTRATOR NOTICE: The query to URIBL was blocked.
                             See
                             http://wiki.apache.org/spamassassin/DnsBlocklists#dnsbl-block
                              for more information.
                             [URI: pengutronix.de]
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
X-Rspamd-Action: no action
X-Rspamd-Server: mx1
X-Stat-Signature: abdafxmzn1mx9rm16qn8tf6tamwbrosp
X-Rspamd-Queue-Id: A3F5820062C
X-Spamd-Result: default: False [-64.61 / 15.00];
	RECEIVED_AUTHENTICATED_BY_MX1(-50.00)[];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW_TRUSTED(-2.00)[pengutronix.de:s=20260414:i=1];
	ARC_ALLOW(-1.00)[pengutronix.de:s=20260414:i=1];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	RCVD_IN_DNSWL_MED(-0.40)[2a0a:edc0:0:900:1d::77:received,2607:7c80:54:3::133:from];
	MAILLIST(-0.20)[mailman];
	R_SPF_ALLOW(-0.20)[+mx:c];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,pengutronix.de:s=20260414];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	FORGED_SENDER(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	TO_DN_SOME(0.00)[];
	FORWARDED(0.00)[barebox@lists.infradead.org];
	RCVD_COUNT_THREE(0.00)[3];
	MIME_TRACE(0.00)[0:+];
	DMARC_NA(0.00)[pengutronix.de];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_THREE(0.00)[3];
	DKIM_TRACE(0.00)[lists.infradead.org:+,pengutronix.de:+];
	FORGED_SENDER_FORWARDING(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[a.fatoum@pengutronix.de,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[]

Hi,

Cc += Stephano, which had a patch for this[1], where I promised to look
into it, but didn't :(

[1]:
https://lore.kernel.org/barebox/66e33b76-4121-4c1c-8a2d-8b6d74e3d3d4@pengutronix.de/

On 12/8/26 9:38 PM, Steffen Trumtrar wrote:
> flush_cacheable_pages() walks a region by the blocks it is mapped with
> and steps on with addr += block_size, starting at an address that need
> not be aligned to the block. In the last section of the 32 bit address
> space, that wraps to a small address below the end of the region, and
> the walk goes on through the whole address space, putting together
> flush ranges that wrap around as well.
> 
> On the STM32MP1 with 1 GiB at 0xc0000000, the guard page is in that
> section, mapped as a whole by mmu_init(). Remapping it as fault page
> flushes from 0xfffd7000 to 0x000d7000, through the zero page that was
> just made a fault page, and barebox hangs.
> 
> Step to the last address of each block and stop at the end of the
> region, with inclusive ends throughout, which don't wrap.
> 
> Fixes: ec878a557bfe ("ARM: mmu32: flush only cacheable pages on remap")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Steffen Trumtrar <s.trumtrar@pengutronix.de>

Can we not use 64-bit arithmetic here like you did in your PBL patch?
There's still the off-by-one issue, but I hope the patch will be easier
to review if we avoid the overflow issue by just using a bigger type.

(Fortunately, on 64-bit systems, the upper bits are reserved..)

Thanks,
Ahmad

> ---
>  arch/arm/cpu/flush_cacheable_pages.h | 20 ++++++++++++++++----
>  1 file changed, 16 insertions(+), 4 deletions(-)
> 
> diff --git a/arch/arm/cpu/flush_cacheable_pages.h b/arch/arm/cpu/flush_cacheable_pages.h
> index a5c54864d4..365cb07ff4 100644
> --- a/arch/arm/cpu/flush_cacheable_pages.h
> +++ b/arch/arm/cpu/flush_cacheable_pages.h
> @@ -25,12 +25,15 @@ static void flush_cacheable_pages(void *start, size_t size)
>  {
>  	mmu_addr_t flush_start = ~0UL, flush_end = ~0UL;
>  	mmu_addr_t region_start, region_end;
> +	mmu_addr_t addr, last;
>  	size_t block_size;
>  	mmu_addr_t *ttb;
> +	bool done = false;
>  
>  	if (!size)
>  		return;
>  
> +	/* inclusive: a region at the end of the address space ends at ~0 */
>  	region_start = PAGE_ALIGN_DOWN((ulong)start);
>  	region_end = PAGE_ALIGN(region_start + size) - 1;
>  
> @@ -44,21 +47,30 @@ static void flush_cacheable_pages(void *start, size_t size)
>  	 * windows being remapped being small, the overhead compared to
>  	 * actually flushing the ranges isn't too significant.
>  	 */
> -	for (mmu_addr_t addr = region_start; addr < region_end; addr += block_size) {
> +	for (addr = region_start; !done; addr = last + 1) {
>  		unsigned level;
>  		mmu_addr_t *pte = find_pte(ttb, addr, &level);
>  
>  		block_size = granule_size(level);
>  
> +		/*
> +		 * The last address of the block addr is in, which need not
> +		 * start at addr. Computed without the end of the block, which
> +		 * is 0 for the last block of the address space.
> +		 */
> +		last = ALIGN_DOWN(addr, block_size) + (block_size - 1);
> +		last = min(last, region_end);
> +		done = last == region_end;
> +
>  		if (!pte || !pte_is_cacheable(*pte, level))
>  			continue;
>  
> -		if (flush_end == addr) {
> +		if (flush_start != ~0UL && flush_end + 1 == addr) {
>  			/*
>  			 * While it's safe to flush the whole block_size,
>  			 * it's unnecessary time waste to go beyond region_end.
>  			 */
> -			flush_end = min(flush_end + block_size, region_end);
> +			flush_end = last;
>  			continue;
>  		}
>  
> @@ -71,7 +83,7 @@ static void flush_cacheable_pages(void *start, size_t size)
>  
>  		/* and start the new contiguous flush area with this page */
>  		flush_start = addr;
> -		flush_end = min(flush_start + block_size, region_end);
> +		flush_end = last;
>  	}
>  
>  	/* The previous loop won't flush the last cached range, so do it here */
> 

-- 
Pengutronix e.K.                  |                             |
Steuerwalder Str. 21              | http://www.pengutronix.de/  |
31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |



